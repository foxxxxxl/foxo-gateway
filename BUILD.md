# 从源码重建 FOXO_3.5.apk

本仓库包含重建 APK 所需的**全部项目源码**：单文件前端（`app/assets/index.html`）、
单文件手机智能体页（`app/assets/agent.html`，CSS/JS/图标全部内联）、完整 dex（含 smali 源）、
新增原生类的 Java 源、二进制 AXML manifest、v3.5 应用图标（5 档 mipmap + 原图）、
版本号补丁脚本。

## 前置条件

| 工具 | 版本 | 用途 |
| :--- | :--- | :--- |
| JDK | 21+ | 汇编 smali / 编译 Java / 签名 |
| Android SDK build-tools | 34.0.0 | `zipalign` / `apksigner` |
| Android SDK platform | android-34 | `android.jar`（编译新增 Java 类时） |
| Python | 3.9+ | 运行构建脚本 |
| smali / baksmali jar | 任意近期版本 | smali ↔ dex |

`build_dex.py` / `build_smali.py` 默认使用下列路径，可用同名环境变量覆盖
（`JAVAC`、`JAR`、`D8`、`SMALI_JAR`、`JAVA`、`ANDROID_JAR`、`ANDROID_BUILD_TOOLS`、
`FOXO_KEYSTORE`、`FOXO_KEY_ALIAS`、`FOXO_KS_PASS`）：

```
C:\Program Files\Eclipse Adoptium\jdk-21.0.13.9-hotspot\bin\
C:\Users\foxxoo\.zcode\workspace\default\apkwork\tools\smali.jar
<workspace>\tools\android\sdk\build-tools\34.0.0\
<workspace>\tools\android\sdk\platforms\android-34\android.jar
```

## 底包 `base/FOXO.base.apk`

`repack.py` 只在原始 FOXO 底包上替换/新增这些文件：`AndroidManifest.xml`、
`assets/index.html`、`assets/agent.html`（新增，底包里没有）、`classes.dex`、
`res/mipmap-*/ic_launcher.png`（v3.5 新图标）。
其余内容（`resources.arsc`、资源、native 库、桌宠素材）原样保留。因此需要一个未打本项目补丁的底包。

底包体积大（约 149 MB，主要是桌宠动画）且受原项目授权约束，**不随仓库分发**。
请从 [Releases](https://github.com/foxxxxxl/foxo-gateway/releases) 下载，
放到 `base/FOXO.base.apk` 后再构建。

## 构建步骤

```bash
# 可选 1：改了 Java 新增类 → 重新编 dex
python scripts/build_dex.py          # → classes_add.dex（新类）

# 可选 2：改了 smali → 重新汇编完整 dex
python scripts/build_smali.py        # → app/classes.dex

# 改版本号（如需）
python scripts/axml_ver.py base/FOXO.base.apk app/AndroidManifest.xml 3.5 379
python scripts/add_perm.py app/AndroidManifest.xml /tmp/man.xml android.permission.MANAGE_EXTERNAL_STORAGE
# 把 /tmp/man.xml 覆盖回 app/AndroidManifest.xml

# 校验前端内联脚本语法
python scripts/jscheck.py

# 重建并签名
python scripts/repack.py             # → FOXO_3.5.apk
```

`repack.py` 会依次做：替换 payload 并写入 `assets/agent.html` → `zipalign -p 4` → `apksigner sign`
（v1+v2+v3）→ `apksigner verify --print-certs` 打印签名指纹。

## 版本号补丁原理

`AndroidManifest.xml` 是二进制 AXML。字符串池里 `versionName` 默认做**等长**原地替换
（`3.1` → `3.5`）。一旦要改成 `3.1.5` 这类变长版本号，必须重建字符串池：
追加新串 → 重算池大小 → 后续 chunk 整体平移 → 把版本属性指向新索引。
`scripts/axml_ver.py` 实现的就是这条路，不重编 `resources.arsc`，也不走 apktool 全量重建。
验证：`aapt2 dump badging FOXO_3.5.apk` 应显示 `versionCode=379 versionName='3.5'`。

## 签名

仓库不含私钥。请在本地准备 JKS，并通过环境变量或 `repack.py` 顶部的常量指定：

```
FOXO_KEYSTORE=path/to/your.jks
FOXO_KEY_ALIAS=youralias
FOXO_KS_PASS=yourpassword
```

发布版使用的证书 SHA-256 指纹为
`c44e7aab128b1e402395fbf993b868b7f30977feca9cc2b80a06ba3fa27cc843`。
若要让自动更新覆盖既有安装，签名必须与此一致。
