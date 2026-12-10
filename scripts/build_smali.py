# -*- coding: utf-8 -*-
"""Assemble app/smali/ back into a complete classes.dex with smali.jar.

This is the authoritative way to rebuild the backend dex: the smali tree under
app/smali/ IS the complete implementation (gateway, login, pet, bridge, FileApi,
PermApi …). The java/ directory holds the readable sources for the classes we
added; scripts/build_dex.py can regenerate their smali if you change them.

Usage:
    python scripts/build_smali.py
Output:
    app/classes.dex
"""
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SMALI_DIR = os.path.join(ROOT, "app", "smali")
OUT = os.path.join(ROOT, "app", "classes.dex")
SMALI_JAR = os.environ.get("SMALI_JAR") or r"C:\Users\foxxoo\.zcode\workspace\default\apkwork\tools\smali.jar"
JAVA = os.environ.get("JAVA") or r"C:\Program Files\Eclipse Adoptium\jdk-21.0.13.9-hotspot\bin\java.exe"

for p in (SMALI_JAR, JAVA, SMALI_DIR):
    if not os.path.exists(p):
        sys.exit("missing: " + p)

if os.path.exists(OUT):
    os.remove(OUT)
r = subprocess.run([JAVA, "-jar", SMALI_JAR, "a", SMALI_DIR, "-o", OUT],
                   capture_output=True, text=True)
print("smali assemble rc", r.returncode, ((r.stdout or "") + (r.stderr or ""))[-800:])
if r.returncode != 0 or not os.path.exists(OUT):
    sys.exit(1)
print("built", OUT, os.path.getsize(OUT), "bytes")
