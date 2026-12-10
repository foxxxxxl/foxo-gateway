# -*- coding: utf-8 -*-
import io, re, subprocess, os

P = r"C:\Users\foxxoo\Documents\deepseek-harness\default-workspace\tmp\_apkx\index.html"
s = io.open(P, encoding="utf-8").read()
blocks = re.findall(r"<script(?![^>]*\bsrc\s*=)[^>]*>(.*?)</script>", s, re.S | re.I)
print("inline scripts:", len(blocks), [len(b) for b in blocks])
out = "\n;\n".join(blocks)
Q = r"C:\Users\foxxoo\Documents\deepseek-harness\default-workspace\tmp\wk\_check.js"
io.open(Q, "w", encoding="utf-8").write(out)
r = subprocess.run(["node", "--check", Q], capture_output=True, text=True, shell=True)
print("rc", r.returncode)
print(r.stdout[-3000:])
print(r.stderr[-4000:])
