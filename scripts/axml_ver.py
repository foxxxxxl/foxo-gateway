# -*- coding: utf-8 -*-
"""改 AndroidManifest.xml 的 versionName / versionCode（支持变长版本号）。

用法:
  python axml_ver.py <src.apk> <out.xml> 3.2 320
"""
import struct
import sys
import zipfile

RES_XML_TYPE = 0x0003
RES_STRING_POOL_TYPE = 0x0001
RES_XML_START_ELEMENT = 0x0102


class Pool(object):
    def __init__(self, buf, off):
        self.off = off
        t, hs, sz = struct.unpack_from("<HHI", buf, off)
        assert t == RES_STRING_POOL_TYPE, hex(t)
        self.size = sz
        (self.cnt, self.style_cnt, self.flags,
         self.str_start, self.style_start) = struct.unpack_from("<IIIII", buf, off + 8)
        assert not (self.flags & 0x100), "UTF-8 pool not supported"
        self.offsets = list(struct.unpack_from("<%dI" % self.cnt, buf, off + 28))
        self.buf = buf

    def get(self, i):
        p = self.off + self.str_start + self.offsets[i]
        n = struct.unpack_from("<H", self.buf, p)[0]
        return self.buf[p + 2:p + 2 + n * 2].decode("utf-16-le", "replace")

    def blob(self):
        end = self.off + (self.style_start if self.style_start else self.size)
        return bytes(self.buf[self.off + self.str_start:end])


def build_pool(pool, extra):
    blob = bytearray(pool.blob())
    offs = list(pool.offsets)
    for s in extra:
        offs.append(len(blob))
        blob += struct.pack("<H", len(s)) + s.encode("utf-16-le") + b"\x00\x00"
    while len(blob) % 4:
        blob += b"\x00"
    cnt = len(offs)
    str_start = 8 + 20 + 4 * cnt
    style_start = 0 if pool.style_cnt == 0 else str_start + len(blob)
    size = str_start + len(blob)
    out = bytearray()
    out += struct.pack("<HHI", RES_STRING_POOL_TYPE, 28, size)
    out += struct.pack("<IIIII", cnt, pool.style_cnt, pool.flags, str_start, style_start)
    for o in offs:
        out += struct.pack("<I", o)
    out += blob
    return bytes(out), cnt


def patch(data, new_name, new_code):
    buf = bytearray(data)
    pool = Pool(buf, 8)
    new_pool, new_cnt = build_pool(pool, [new_name])
    new_index = new_cnt - 1
    out = bytearray(buf[:8])
    out += new_pool
    out += buf[8 + pool.size:]
    # 根 chunk size
    struct.pack_into("<I", out, 4, len(out))

    p2 = Pool(out, 8)
    off = 8 + p2.size
    while off < len(out):
        t, hs, sz = struct.unpack_from("<HHI", out, off)
        if t != RES_XML_START_ELEMENT:
            off += sz
            continue
        name_i = struct.unpack_from("<I", out, off + 20)[0]
        name = p2.get(name_i)
        a_start, a_size, a_count = struct.unpack_from("<HHH", out, off + 24)
        base = off + hs + (a_start if a_start else 20)
        for k in range(a_count):
            ap = base + k * a_size
            ns_i, nm_i, raw_i = struct.unpack_from("<III", out, ap)
            nm = p2.get(nm_i)
            if name == "manifest" and nm == "versionName":
                struct.pack_into("<I", out, ap + 8, new_index)
                struct.pack_into("<I", out, ap + 16, new_index)
                print("versionName ->", new_name, "index", new_index)
            elif name == "manifest" and nm == "versionCode":
                struct.pack_into("<I", out, ap + 16, new_code)
                print("versionCode ->", new_code)
        if name == "manifest":
            break
        off += sz
    return bytes(out)


if __name__ == "__main__":
    src, dst, name, code = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
    data = zipfile.ZipFile(src).read("AndroidManifest.xml")
    out = patch(data, name, code)
    open(dst, "wb").write(out)
    print("wrote", dst, len(data), "->", len(out))
