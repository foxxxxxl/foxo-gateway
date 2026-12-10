# -*- coding: utf-8 -*-
"""在二进制 AndroidManifest.xml 里追加一条 uses-permission（复用已有节点结构，只换字符串索引）。

用法: python add_perm.py <in.xml> <out.xml> android.permission.MANAGE_EXTERNAL_STORAGE
"""
import struct
import sys

sys.path.insert(0, r"tmp\wk")
from axml_ver import Pool, build_pool  # noqa

RES_XML_START_ELEMENT = 0x0102
RES_XML_END_ELEMENT = 0x0103


def nodes(buf, start):
    off = start
    out = []
    while off + 8 <= len(buf):
        t, hs, sz = struct.unpack_from("<HHI", buf, off)
        if sz <= 0 or off + sz > len(buf):
            break
        name = None
        if t == RES_XML_START_ELEMENT:
            name_i = struct.unpack_from("<I", buf, off + 20)[0]
            name = name_i
        out.append((off, t, sz, name))
        off += sz
    return out


def main(src, dst, perm):
    data = bytearray(open(src, "rb").read())
    pool = Pool(data, 8)
    new_pool, new_cnt = build_pool(pool, [perm])
    new_index = new_cnt - 1
    out = bytearray(data[:8])
    out += new_pool
    out += data[8 + pool.size:]

    p2 = Pool(out, 8)
    seq = nodes(out, 8 + p2.size)
    names = {i: (p2.get(n[3]) if n[3] is not None else None) for i, n in enumerate(seq)}

    first = None
    first_end = None
    last_end = None
    for i, (off, t, sz, name_i) in enumerate(seq):
        if t == RES_XML_START_ELEMENT and names[i] == "uses-permission":
            if first is None:
                first = (off, sz)
                j = i + 1
                if j < len(seq) and seq[j][1] == RES_XML_END_ELEMENT:
                    first_end = seq[j][0] + seq[j][2]
            last_end = None
            for k in range(i + 1, min(i + 3, len(seq))):
                if seq[k][1] == RES_XML_END_ELEMENT:
                    last_end = seq[k][0] + seq[k][2]
    if first is None or first_end is None or last_end is None:
        sys.exit("no uses-permission found")

    off0, sz0 = first
    # 复制「第一条 uses-permission 的 START+END 一对」，替换属性里的字符串索引
    blk = bytearray(out[off0:first_end])
    hs = struct.unpack_from("<H", out, off0 + 2)[0]
    a_start, a_size, a_cnt = struct.unpack_from("<HHH", out, off0 + 24)
    assert a_cnt == 1, "expect 1 attribute, got %d" % a_cnt
    base = hs + (a_start if a_start else 20)
    struct.pack_into("<I", blk, base + 8, new_index)    # rawValue
    struct.pack_into("<I", blk, base + 16, new_index)   # typed value data

    ins = last_end
    res = bytearray(out[:ins]) + bytes(blk) + bytearray(out[ins:])
    struct.pack_into("<I", res, 4, len(res))
    open(dst, "wb").write(bytes(res))
    print("added", perm, "idx", new_index, "insert at", ins, "size", len(out), "->", len(res))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2], sys.argv[3])
