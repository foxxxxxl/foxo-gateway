# -*- coding: utf-8 -*-
"""Build the clean Java classes for FOXO (FileApi / PermApi / KeepAwake / Notif / NotifReq / AutoRoute)
into a single DEX. Requires JDK 21 + Android SDK android-34.

This mirrors the original build: javac -> jar -> d8 --lib android.jar.
The resulting classes.dex is consumed by scripts/repack.py.
"""
import os
import shutil
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
JAVA_DIR = os.path.join(ROOT, "java")
BUILD = os.path.join(ROOT, ".build-java")
OUT = os.path.join(ROOT, "classes_add.dex")

JAVAC = os.environ.get("JAVAC") or r"C:\Program Files\Eclipse Adoptium\jdk-21.0.13.9-hotspot\bin\javac.exe"
JAR = os.environ.get("JAR") or r"C:\Program Files\Eclipse Adoptium\jdk-21.0.13.9-hotspot\bin\jar.exe"
D8 = os.environ.get("D8") or r"C:\Users\foxxoo\Documents\deepseek-harness\default-workspace\tools\android\sdk\build-tools\34.0.0\d8.bat"
ANDROID_JAR = os.environ.get("ANDROID_JAR") or r"C:\Users\foxxoo\Documents\deepseek-harness\default-workspace\tools\android\sdk\platforms\android-34\android.jar"

for p in (JAVAC, JAR, D8, ANDROID_JAR):
    if not os.path.exists(p):
        sys.exit("missing tool: " + p)

if os.path.isdir(BUILD):
    shutil.rmtree(BUILD)
os.makedirs(BUILD)

srcs = []
for dp, _, fs in os.walk(JAVA_DIR):
    for f in fs:
        if f.endswith(".java"):
            srcs.append(os.path.join(dp, f))
if not srcs:
    sys.exit("no java sources under " + JAVA_DIR)

r = subprocess.run([JAVAC, "-source", "8", "-target", "8",
                    "-bootclasspath", ANDROID_JAR,
                    "-d", BUILD] + srcs, capture_output=True, text=True)
print("javac rc", r.returncode, (r.stderr or "")[-1000:])
if r.returncode != 0:
    sys.exit(1)

classes = []
for dp, _, fs in os.walk(BUILD):
    for f in fs:
        if f.endswith(".class"):
            classes.append(os.path.relpath(os.path.join(dp, f), BUILD))

jar_path = os.path.join(BUILD, "classes.jar")
r = subprocess.run([JAR, "cf", jar_path] + classes, cwd=BUILD, capture_output=True, text=True)
print("jar rc", r.returncode, (r.stderr or "")[-500:])
if r.returncode != 0:
    sys.exit(1)

if os.path.exists(OUT):
    os.remove(OUT)
r = subprocess.run([D8, "--lib", ANDROID_JAR, "--output", ROOT, jar_path],
                   capture_output=True, text=True, shell=True)
print("d8 rc", r.returncode, ((r.stdout or "") + (r.stderr or ""))[-1000:])
if r.returncode != 0 or not os.path.exists(OUT):
    sys.exit("d8 failed / no output")

print("built", OUT, os.path.getsize(OUT), "bytes")
