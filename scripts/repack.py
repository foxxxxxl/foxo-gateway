# -*- coding: utf-8 -*-
"""Rebuild FOXO_3.5.apk from the pristine base plus this repository's payload.

Usage:
    python scripts/repack.py

Inputs (relative to repo root):
    app/AndroidManifest.xml   binary AXML with versionName=3.5 / versionCode=379
    app/assets/index.html     single-file frontend
    app/classes.dex           complete dex (backend smali + added Java classes)
    app/res/mipmap-*/ic_launcher.png   launcher icons (v3.5 new app icon)
    base/FOXO.base.apk        pristine reference APK (not redistributed; see BUILD.md)

Output:
    FOXO_3.5.apk              signed, zipaligned, v1+v2+v3
"""
import os
import shutil
import subprocess
import sys
import zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BT = os.environ.get("ANDROID_BUILD_TOOLS") or r"C:\Users\foxxoo\Documents\deepseek-harness\default-workspace\tools\android\sdk\build-tools\34.0.0"
KEYSTORE = os.environ.get("FOXO_KEYSTORE") or r"C:\Users\foxxoo\.zcode\workspace\default\apkwork\foxo2.ks"
ALIAS = os.environ.get("FOXO_KEY_ALIAS") or "foxo"
KSPASS = os.environ.get("FOXO_KS_PASS") or "android"
BASE = os.path.join(ROOT, "base", "FOXO.base.apk")
MAN = os.path.join(ROOT, "app", "AndroidManifest.xml")
HTML = os.path.join(ROOT, "app", "assets", "index.html")
AGENT = os.path.join(ROOT, "app", "assets", "agent.html")
DEX = os.path.join(ROOT, "app", "classes.dex")
ICON_DIR = os.path.join(ROOT, "app", "res")
OUT = os.path.join(ROOT, "FOXO_3.5.apk")
UNSIGNED = os.path.join(ROOT, "build_unsigned.apk")
ALIGNED = os.path.join(ROOT, "build_aligned.apk")
SIGNED = os.path.join(ROOT, "build_signed.apk")

for p in (BASE, MAN, HTML, AGENT, DEX):
    if not os.path.exists(p):
        sys.exit("missing " + p)

man_bytes = open(MAN, "rb").read()
html_bytes = open(HTML, "rb").read()
agent_bytes = open(AGENT, "rb").read()
dex_bytes = open(DEX, "rb").read()
icons = {}
if os.path.isdir(ICON_DIR):
    for sub in os.listdir(ICON_DIR):
        if not sub.startswith("mipmap-"):
            continue
        p = os.path.join(ICON_DIR, sub, "ic_launcher.png")
        if os.path.isfile(p):
            icons["res/%s/ic_launcher.png" % sub] = open(p, "rb").read()
print("man", len(man_bytes), "html", len(html_bytes), "agent", len(agent_bytes),
      "dex", len(dex_bytes), "icons", len(icons))

changed = []
for p in (UNSIGNED, ALIGNED, SIGNED, OUT):
    if os.path.exists(p):
        os.remove(p)
with zipfile.ZipFile(BASE) as zin, zipfile.ZipFile(UNSIGNED, "w") as zout:
    for it in zin.infolist():
        data = zin.read(it.filename)
        ct = it.compress_type
        if it.filename == "AndroidManifest.xml":
            data, ct = man_bytes, zipfile.ZIP_DEFLATED
            changed.append(it.filename)
        elif it.filename == "assets/index.html":
            data = html_bytes
            changed.append(it.filename)
        elif it.filename == "classes.dex":
            data, ct = dex_bytes, zipfile.ZIP_STORED
            changed.append(it.filename)
        elif it.filename in icons:
            data = icons[it.filename]
            changed.append(it.filename)
        zi = zipfile.ZipInfo(it.filename, date_time=it.date_time)
        zi.compress_type = ct
        zi.external_attr = it.external_attr
        zi.internal_attr = it.internal_attr
        zi.create_system = it.create_system
        zout.writestr(zi, data)
    agent_info = zipfile.ZipInfo("assets/agent.html", date_time=(2024, 1, 1, 0, 0, 0))
    agent_info.compress_type = zipfile.ZIP_DEFLATED
    zout.writestr(agent_info, agent_bytes)
    changed.append("assets/agent.html")
print("changed", changed)

r = subprocess.run([os.path.join(BT, "zipalign.exe"), "-f", "-p", "4", UNSIGNED, ALIGNED],
                   capture_output=True, text=True)
print("zipalign rc", r.returncode, ((r.stdout or "") + (r.stderr or ""))[-200:])
if r.returncode != 0:
    sys.exit(1)

r = subprocess.run([os.path.join(BT, "apksigner.bat"), "sign",
                    "--ks", KEYSTORE, "--ks-key-alias", ALIAS,
                    "--ks-pass", "pass:" + KSPASS, "--key-pass", "pass:" + KSPASS,
                    "--v1-signing-enabled", "true", "--v2-signing-enabled", "true",
                    "--v3-signing-enabled", "true", "--out", SIGNED, ALIGNED],
                   capture_output=True, text=True, shell=True)
print("apksigner rc", r.returncode, ((r.stdout or "") + (r.stderr or ""))[-400:])
if r.returncode != 0:
    sys.exit(1)

r = subprocess.run([os.path.join(BT, "apksigner.bat"), "verify", "--print-certs", SIGNED],
                   capture_output=True, text=True, shell=True)
for line in ((r.stdout or "") + (r.stderr or "")).splitlines():
    if "SHA-256" in line or "Verifies" in line:
        print(" ", line.strip())

shutil.copyfile(SIGNED, OUT)
print("built ->", OUT, os.path.getsize(OUT), "bytes")
