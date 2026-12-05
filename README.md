<div align="center">

<img src="docs/assets/banner.svg" width="100%" alt="FOXO Gateway" />

<br />

# FOXO Gateway

**把 25 家 AI 渠道的免费额度，收进一个 `http://127.0.0.1:8080/v1`。**

装一个 App，手机就变成一台 **OpenAI 兼容网关**：协议翻译、流式转换、多账号轮换、一键签到，
全部在设备内完成 —— 请求从你的手机直接发往厂商，**不经过作者或任何第三方服务器**。

<br />

[![Release](https://img.shields.io/badge/release-3.1.5-6C5CE7?style=for-the-badge&logo=android&logoColor=white)](../../releases)
[![Platform](https://img.shields.io/badge/Android-7.0%2B-3DDC84?style=for-the-badge&logo=android&logoColor=white)](#-快速开始)
[![Size](https://img.shields.io/badge/APK-148.8%20MB-F39C12?style=for-the-badge&logo=android&logoColor=white)](#-快速开始)
[![License](https://img.shields.io/badge/license-MIT-2F80ED?style=for-the-badge)](LICENSE)
[![Stars](https://img.shields.io/github/stars/foxxxxxl/wangguan?style=for-the-badge&color=F7B500)](../../stargazers)
[![PRs](https://img.shields.io/badge/PRs-welcome-00D6A3?style=for-the-badge)](../../pulls)

<p>
  <a href="#-快速开始">快速开始</a> ·
  <a href="#-界面预览">界面预览</a> ·
  <a href="#-渠道矩阵">渠道矩阵</a> ·
  <a href="#-桌宠系统">桌宠系统</a> ·
  <a href="#-语音合成">语音合成</a> ·
  <a href="#-常见问题">FAQ</a>
</p>

</div>

---

> [!IMPORTANT]
> **网关跑在你自己手机上。** 它只做协议翻译，请求体由设备直接发往上游厂商；
> 你的 API Key、Cookie、令牌只保存在本机 `localStorage` 里，不上传、不同步、不经过任何中转服务器。

---

## 目录

- [✨ 为什么是它](#-为什么是它)
- [🖼️ 界面预览](#️-界面预览)
- [🚀 快速开始](#-快速开始)
- [🧩 渠道矩阵](#-渠道矩阵)
  - [第 1 组 · 免登录直连](#第-1-组--免登录直连7-家)
  - [第 2 组 · 免费额度](#第-2-组--免费额度11-家)
  - [第 3 组 · 供应商账号](#第-3-组--供应商账号7-家)
  - [第 4 组 · 自定义](#第-4-组--自定义)
- [🔌 协议适配](#-协议适配)
- [🐾 桌宠系统](#-桌宠系统)
- [🎙️ 语音合成](#️-语音合成)
- [🔄 更新机制](#-更新机制)
- [🏗️ 架构](#️-架构)
- [📁 目录结构](#-目录结构)
- [🛠️ 构建](#️-构建)
- [🗓️ 版本历史](#️-版本历史)
- [❓ 常见问题](#-常见问题)
- [🗺️ Roadmap](#️-roadmap)
- [💛 支持作者](#-支持作者)
- [🙏 致谢](#-致谢)
- [⚠️ 免责声明](#️-免责声明)

---

## ✨ 为什么是它

| 能力 | 说明 |
| :--- | :--- |
| 🧩 **协议适配** | 把各家的非标准请求体、非标准认证头、非标准 SSE 帧，统一翻译成 OpenAI 语义 |
| 🌊 **流式转换** | 上游自定义事件（如 `event: output` + `data.response`）实时转成 `chat.completion.chunk` |
| ✂️ **增量合并** | 上游发全量快照时按前缀差量裁剪，客户端不会重复渲染 |
| 🔁 **多账号轮换** | 同一上游可登录多个账号，失败自动切到下一个 |
| 🔑 **凭证刷新** | JWT / Cookie 过期前主动刷新，避免请求半路 401 |
| ✅ **一键签到** | 站在服务商页就能签到/领任务，积分到账实时回显 |
| 🎯 **模型开关** | 逐模型勾选，未勾选的不会出现在 `/v1/models` 里 |
| 🎁 **免费模型过滤** | 硅基流动「一键获取免费模型」：只拉零价格模型，付费的自动过滤 |
| 🐾 **桌宠陪伴** | 8 套形象、71 个动作、贴边悬挂、语音回复，桌宠真的会动、会说话 |
| 🔄 **自动更新** | 7 条镜像自动测速，启动 3 秒内静默检查新版本 |
| 🔒 **零中转** | 请求链路只有「你的手机 → 厂商」，没有中间服务器 |
| 📦 **单文件前端** | 整个 UI 就是一个 `assets/index.html`，改皮肤、加渠道不需要会 Android |

对外只暴露两个标准接口：

```http
GET  /v1/models
POST /v1/chat/completions      # 支持 "stream": true
```

---

## 🖼️ 界面预览

<div align="center">

| 模型 / 对话 | 白嫖 | 服务商 |
| :---: | :---: | :---: |
| <img src="docs/screenshots/01_home.png" width="230" /> | <img src="docs/screenshots/02_free.png" width="230" /> | <img src="docs/screenshots/04_prov.png" width="230" /> |
| **网关** | **桌宠形象** | **语音回复** |
| <img src="docs/screenshots/07_gw.png" width="230" /> | <img src="docs/screenshots/08_gw2.png" width="230" /> | <img src="docs/screenshots/10_gw4.png" width="230" /> |

<sub>界面为 `assets/index.html` 单文件前端，截图按手机视口 412×915（同真机 720×1600 @1.75x）渲染，版本 v3.1.5</sub>

</div>

---

## 🚀 快速开始

### 1. 装

从 [Releases](../../releases) 下载最新 APK（仓库只放源码，安装包走 Releases）。

- 系统要求：**Android 7.0+**，安装包 **148.8 MB**（内含 71 段桌宠动画，占大头）
- 首次安装需允许「安装未知来源应用」
- 国内机型建议在系统设置里给 App 打开：**悬浮窗**、**后台保活 / 忽略电池优化**

### 2. 接渠道

进 App 底部标签页 **「白嫖」**，挑一家点「添加账号」：

| 渠道类型 | 你要做的事 |
| :--- | :--- |
| 免登录直连 | 什么都不用填，选模型即可用 |
| 免费额度 | 填 API Key（页面里的「获取」会直接跳到厂商 Key 页） |
| 供应商账号 | 直接点「登录」，走手机号 / 扫码 / 设备码，登录后自动拉模型目录 |

### 3. 选模型

去 **「选模型」** 页勾选要暴露给网关的模型（默认只开免费/免登录的）。

### 4. 启动网关

去 **「网关」** 页点「启动网关」，记下端口和密钥：

```http
http://127.0.0.1:8080/v1
Authorization: Bearer <网关密钥>
```

### 5. 接到任意客户端

| 客户端 | Base URL 填法 |
| :--- | :--- |
| **Cherry Studio** | `http://<手机IP>:8080/v1`（同局域网）或 `http://127.0.0.1:8080/v1`（本机） |
| **ChatBox / LobeChat** | 同上，模型名从 `/v1/models` 里挑 |
| **OpenAI SDK** | `base_url="http://127.0.0.1:8080/v1"` |
| **IDE 插件**（Cline / Continue 等） | 选「OpenAI Compatible」，填同上地址 |

命令行验证一下：

```bash
curl http://127.0.0.1:8080/v1/models \
  -H "Authorization: Bearer <网关密钥>"

curl http://127.0.0.1:8080/v1/chat/completions \
  -H "Authorization: Bearer <网关密钥>" \
  -H "Content-Type: application/json" \
  -d '{"model":"<模型名>","messages":[{"role":"user","content":"你好"}],"stream":true}'
```

> **提示**：想给同局域网的电脑用，就把手机 Wi-Fi 的 IP 填进去（`192.168.x.x:8080`）；
> 只想本机用，保持 `127.0.0.1` 就好 —— 后者不会暴露到局域网。

---

## 🧩 渠道矩阵

**25 个内置渠道，分 4 组**，全部直连上游。渠道清单会随上游变化，以「白嫖 / 服务商」页实际显示为准。

<div align="center">

| 分组 | 数量 | 需要 Key | 需要登录 | 入口 |
| :--- | :---: | :---: | :---: | :--- |
| 🟣 免登录直连 | 7 | ❌ | ❌ | 装好即用 |
| 🔵 免费额度 | 11 | ✅ | ❌ | 「白嫖」页 |
| 🟢 供应商账号 | 7 | ❌ | ✅ | 「服务商」页 |
| ⚪ 自定义 | ∞ | 看你 | 看你 | 手动填 Base URL |

</div>

### 第 1 组 · 免登录直连（7 家）

**不注册、不填 Key，装好就能调。**

| # | 渠道 | 归属 | 上游地址 | 备注 |
| :---: | :--- | :--- | :--- | :--- |
| 1 | **Pollinations** | Pollinations.ai | `text.pollinations.ai/openai` | 匿名通道，单一免费模型，约 45 秒/IP |
| 2 | **LLM7** | llm7.io | `api.llm7.io/v1` | 匿名每日约 60 次，可选 Key |
| 3 | **OVHcloud Kepler** | OVHcloud | `oai.endpoints.kepler.ai.cloud.ovh.net/v1` | 公共 AI Endpoints，无 SLA |
| 4 | **BlockRun** | NVIDIA 中国 | `blockrun.ai/api/v1` | 只保留 `billing_mode=free` 的公共模型池 |
| 5 | **Kilo 免费池** | Kilo | `api.kilo.ai/api/gateway/v1` | 只保留 `isFree=true` |
| 6 | **free.ai** | free.ai 自托管 | `api.free.ai/v1` | 只保留 self-hosted 且标价 0 |
| 7 | **AI Horde** | 社区众包 | `oai.aihorde.net/v1` | 社区显卡排队，速度看运气 |

### 第 2 组 · 免费额度（11 家）

**注册就有额度，不用每天签到。**

| 渠道 | 归属 | 上游地址 | 备注 |
| :--- | :--- | :--- | :--- |
| **书生端砚** | 上海 AI 实验室 | `discovery-api.intern-ai.org.cn/v1` | 书生·端砚科研模型，测试期每月免费墨点 |
| **Agnes AI** | Agnes | `apihub.agnes-ai.com/v1` | FCC 线路，推理以 think 标签返回 |
| **魔搭社区** | 阿里 · ModelScope | `api-inference.modelscope.cn/v1` | API-Inference，注册即可免费用 |
| **TokenRouter** | TokenRouter | `api.tokenrouter.com/v1` | 一个令牌调多家模型 |
| **AMD Radeon** | AMD 开发者云 | `developer.amd.com.cn/radeon/api/v1` | Radeon 云端推理 |
| **商汤日日新** | 商汤 SenseNova | `token.sensenova.cn/v1` | 新用户赠送额度（Token Plan 公测） |
| **Cline** | Cline | `api.cline.bot/api/v1` | Cline 账号免费额度 |
| **硅基流动** | SiliconFlow | `api.siliconflow.cn/v1` | 注册送额度，国内站 `.cn` / 国际站 `.com` |
| **云翼AI** 🆕 | 天翼AI开放平台 | `api-maas.teleai.com.cn/v1` | 中国电信星辰大模型，注册送体验额度 |
| **OpenRouter** | OpenRouter | `openrouter.ai/api/v1` | 免费路由，每天约 200 次，免信用卡 |
| **Gemini** | Google AI Studio | `generativelanguage.googleapis.com/v1beta/openai` | 免费层按模型限速 |

> 💡 **硅基流动的「一键获取免费模型」**：点一下只拉 **零价格模型**（当前 11 个，如 `Qwen/Qwen3-8B`、
> `THUDM/GLM-4-9B-0414`、`zai-org/GLM-5.3-Flash`、`deepseek-ai/DeepSeek-R1-0528-Qwen3-8B` 等），
> 付费模型自动过滤，不会再出现「看着能用、一调就 402」。

### 第 3 组 · 供应商账号（7 家）

**登录后自动接入，账号积分 / 每日额度直接变成可调模型。**

| 渠道 | 归属 | 登录方式 | 说明 |
| :--- | :--- | :--- | :--- |
| **TRAE** | 字节 | 手机号 | 每日额度，SSE 需要协议翻转 |
| **Loomy** | 讯飞 | 微信扫码 / 短信验证码 | Cookie 认证 |
| **LobsterAI** | 有道 | 网页登录 | 龙虾 · 每日签到积分 |
| **Qoder** | 阿里系 | 网页登录 | 每日 100 Credits，加密推理端点 |
| **Qoder 中国版** | 阿里系 | 网页登录 | 中国版端点与模型池 |
| **MiniMax Code** | MiniMax | 设备码 + PKCE | 每日签到 |
| **ZCode** | 智谱 | 浏览器登录 | 走 `open.bigmodel.cn` 编码套餐端点 |

签到按钮就在每家卡片的按钮行里，点一下对该公司**所有已启用账号**依次执行，
成功带积分、失败带原因，结果显示在账号行上。

### 第 4 组 · 自定义

任何 OpenAI 兼容接口都能接：填 **Base URL + Key + 模型名**，保存即出现在 `/v1/models` 里。

---

## 🔌 协议适配

下面这些渠道**不走标准 OpenAI 格式**，网关里各有一个适配器：

| 渠道 | 协议特点 |
| :--- | :--- |
| **TRAE** | SSE 是 `event: output` + `data.response`，需要重组成 `chat.completion.chunk` |
| **Loomy** | Cookie 认证（`ssoSessionId` + `account_id` + `token`），需要定时续期 |
| **LobsterAI** | 代理端点 + 每日签到积分体系，模型名带前缀 |
| **Qoder / Qoder 中国版** | 加密推理端点，`model` 是内部代号（`qmodel_*`、`kmodel_*`…） |
| **MiniMax Code** | 设备码 + PKCE 换 token，模型表按账号动态返回 |
| **ZCode** | 智谱编码套餐端点，鉴权与标准 Key 不同 |
| **云翼AI** | 标准 OpenAI 协议，但支持 `x-api-key` 与 `session-id` 两种头（**二选一，别同时传**） |

适配层统一做了三件事：**请求体改写 → 认证头注入 → 响应流重组**。

---

## 🐾 桌宠系统

网关页里藏着这个 App 最有意思的部分：一个悬浮在桌面上的桌宠。

<div align="center">
<img src="docs/screenshots/08_gw2.png" width="260" alt="桌宠形象" />
</div>

| 能力 | 说明 |
| :--- | :--- |
| **8 套形象** | DeepSeek（大肥鱼，经典动图）/ GPT / Claude / Gemini / Qwen / GLM / Grok / Kimi |
| **71 段动画** | 除大肥鱼外每套 10 个动作（待机呼吸、写代码、中秋赏月、傲娇生气…），60 帧 @ 12fps |
| **5 秒轮换** | 待机时随机切下一个动作，标题栏高度恒定不跳动 |
| **尺寸可调** | 80% ~ 320%，滑块实时生效，形象本体按「大肥鱼比例」排版 |
| **四边贴边** | 拖到屏幕任意一边都会吸附到边缘，左右可越界半个身位做成「挂边」效果 |
| **气泡贴合** | 对话气泡自动贴近头顶（约 10dp），不再悬空 |
| **语音回复** | 接 6 家 TTS，桌宠开口说话 + 口型驱动 |
| **点击穿透** | 只在形象区域响应点击，其余区域可点到底下的 App |

> 桌宠素材来自 [hunmer/aboutme-pets](https://github.com/hunmer/aboutme-pets)（每只 90~160 个动作，
> 本项目按「本体包围盒」裁切、等比缩放到 256px 后压成 WebP 动画，71 个动作共 89 MB）。

---

## 🎙️ 语音合成

「网关」页 → 打开 **语音回复** 开关 → 选厂商、填密钥/音色/模型。**开关关着时这些配置项全部隐藏。**

| 厂商 | 端点 | 密钥格式 | 音色格式 | 备注 |
| :--- | :--- | :--- | :--- | :--- |
| **Fish Audio** | `api.fish.audio/v1/tts` | `Bearer <Key>` | `reference_id` | 默认 `s2.1-pro-free`，可克隆音色 |
| **MiniMax** | `api.minimax.chat/v1/t2a_v2` | `GroupId｜APIKey` | `voice_id` | 返回十六进制音频，本地解码 |
| **阿里百炼** | `dashscope.aliyuncs.com/.../multimodal-generation` | `sk-...` | `Cherry` 等 | Qwen-TTS，返回音频 URL |
| **ElevenLabs** | `api.elevenlabs.io/v1/text-to-speech/<voice>` | `xi-api-key` | `voice_id` | `mp3_44100_128` |
| **火山引擎** | `openspeech.bytedance.com/api/v1/tts` | `appid｜token` | `voice_type` | 带 cluster，每次请求唯一 reqid |
| **硅基流动** 🆕 | `api.siliconflow.cn/v1/audio/speech` | `sk-...` | `模型:音色` | 如 `FunAudioLLM/CosyVoice2-0.5B:alex` |

每家后面都有「复制官网链接」按钮，点了直接进 Key 管理页；
切换厂商会自动拉取可选音色/模型列表（拿不到就退回内置候选，也可以手填）。

---

## 🔄 更新机制

App 启动 **3 秒后自动静默检查**更新，来源是仓库里的 `foxo_version.json`：

```json
{
  "version": "3.1.5",
  "url": "https://pan.xunlei.com/s/...",
  "note": "1. 白嫖页新增「云翼AI」…\n2. 硅基流动改为「一键获取免费模型」…",
  "minVersion": "2.0"
}
```

| 字段 | 作用 |
| :--- | :--- |
| `version` | 与 App 内 `APP_VER` 比对，大于当前版本才弹窗 |
| `url` | 点「立即更新」跳转的下载地址（网盘 / Releases 都行） |
| `note` | 更新说明，支持 `\n` 换行 |
| `minVersion` | 低于此版本的客户端**隐藏「以后再说」**，只能更新（必须带小数点生效） |

**7 条镜像自动回退**：`gh-proxy` → `raw.githubusercontent.com` → jsDelivr（4 个节点）→ `ghfast`，
单条 6 秒超时，全挂才提示「连不上」。点过「以后再说」的同一版本不会重复打扰，手动点「检查更新」仍可再弹。

---

## 🏗️ 架构

```
  客户端（Cherry Studio / ChatBox / IDE 插件 / curl）
        │
        │  POST /v1/chat/completions   (OpenAI 格式, stream 可选)
        ▼
┌──────────────────────────────────────────────────────────┐
│  CustomRoute —— 设备内本地 HTTP 服务（跑在你手机上）        │
│                                                          │
│  ① 读 model 前缀            → 判断走哪家上游               │
│  ② 取账号池                 → 轮换 / 刷新 / 失败重试        │
│  ③ 协议适配器               → 请求体重写 + 认证头注入       │
│  ④ SSE 重组                 → 全量快照差分 / 自定义事件归一  │
└──────────────────────────────────────────────────────────┘
        │                    │                    │
        ├─ 标准 OpenAI ──────┤                    │
        ├─ Cookie 认证 ──────┤  直连厂商服务器     │
        ├─ 自定义 SSE ───────┤  （没有中间服务器）  │
        └─ 数字 modelType ───┘                    │
        ▼
  OpenAI chunk 流 (SSE)  →  回到客户端
```

**为什么快 / 为什么安全**：网关和客户端都在本机，走 loopback，零网络跳数；
上游请求由 App 进程直接发出，Key 不出设备。

---

## 📁 目录结构

```
wangguan/
├── assets/
│   └── index.html                 # 单文件前端：对话 / 白嫖 / 服务商 / 选模型 / 统计 / 网关
├── inject/com/nbasdws/zjsj/
│   ├── CustomRoute.java           # 网关路由：上游协议适配 + SSE 转换（~73 KB）
│   └── WebLogin.java              # 网页登录：Cookie 抓取、凭证解析、模型目录拉取（~38 KB）
├── scripts/
│   ├── repack.py                  # 重建 APK：替换 assets 与 dex，4 字节对齐
│   ├── strip_comments.py          # 源码注释剥离
│   └── inject_secrets.py          # 构建时注入上游签名密钥
├── docs/
│   ├── assets/                    # banner / logo
│   └── screenshots/               # 界面截图
└── README.md
```

### 密钥占位符

源码里所有上游私有签名密钥都是占位符，构建时才替换：

| 占位符 | 用途 |
| :--- | :--- |
| `__SIGN_KEY_CHATGLM__` | 某上游请求签名 |
| `__SIGN_KEY_ZHIPU__` | 另一上游请求签名 |

---

## 🛠️ 构建

```bash
# 1. 准备：JDK 11+、Android SDK build-tools（aapt2 / zipalign / apksigner）、Python 3.9+
# 2. 注入密钥（真实值不入库）
python scripts/inject_secrets.py

# 3. 重建 APK（替换 assets/index.html 与 classes.dex，4 字节对齐）
python scripts/repack.py

# 4. 签名
apksigner sign --ks your.jks --ks-key-alias youralias app-release.apk
apksigner verify --print-certs app-release.apk
```

版本号是怎么改的（踩过的坑）：`AndroidManifest.xml` 是二进制 AXML，字符串池里
`versionName` 默认做**等长**原地替换（`2.7` → `3.1`）。一旦要改成 `3.1.5` 这种变长版本号，
就必须**重建字符串池**：追加新串 → 重算池大小 → 后续 chunk 整体平移 → 把版本属性指向新索引。
本项目用的就是这条路（不重编 `resources.arsc`，也不走 apktool 全量重建），
`aapt2 dump badging` 验证 `versionCode=315` / `versionName=3.1.5` 通过。

---

## 🗓️ 版本历史

| 版本 | 亮点 |
| :--- | :--- |
| **v3.1.5** | 版本号改 3.1.5（AXML 变长补丁）；云翼AI 接入；硅基流动「一键获取免费模型」；语音新增硅基流动 |
| **v3.1** | 修复 7 个桌宠头像裂图 / 名字 null；语音改 5 厂商可选 + 配置只在开关打开时显示；按钮精简为两个 |
| **v3.0** | 桌宠形象系统上线（8 套形象、71 段动画、四边贴边、气泡贴合、语音回复） |
| **v2.9** | 白嫖页渠道扩充；协议适配层重构（多账号轮换 + 凭证刷新） |
| **v2.7** | 版本号原地修补方案（二进制 AXML 等长替换） |
| 更早 | 见 [Releases](../../releases) |

---

## ❓ 常见问题

<details>
<summary><b>为什么打开 App 没提示更新？</b></summary>

三种可能：① 远端 `foxo_version.json` 的 `version` 与你当前版本相同（那就是「已是最新」）；
② 你点过「以后再说」，同一版本不再自动打扰（手动「检查更新」仍会弹）；
③ 7 条镜像全部超时（只会在页面上显示「连不上」，不弹窗）。
</details>

<details>
<summary><b>在电脑上用了手机上的网关，会不会把 Key 暴露给局域网？</b></summary>

只有你显式把 Base URL 写成 `http://<手机IP>:8080/v1` 时才对局域网开放，
且需要网关密钥（`Authorization: Bearer`）。只想自己用就保持 `127.0.0.1`。
</details>

<details>
<summary><b>「一键获取免费模型」拉不到模型？</b></summary>

硅基流动的 `/v1/models` 不带价格字段，免费判定靠内置名单（当前 11 个零价对话模型）。
如果上游调整了免费名单，页面会提示「没认出免费模型（名单可能过期）」并退回全部模型 ——
这时候手动删掉付费模型即可，欢迎提 PR 更新名单。
</details>

<details>
<summary><b>免费额度用完了怎么办？</b></summary>

同一家可以登多个账号自动轮换；也可以去「白嫖」页换一家，或接一家的自定义渠道。
本项目只做协议适配，不提供、也不代管任何额度。
</details>

<details>
<summary><b>桌宠占资源吗？</b></summary>

71 段 WebP 动画约 89 MB，运行时常驻只有当前那一段（约 1.2 MB 解码后）。
低端机建议把尺寸调到 100% 左右。
</details>

---

## 🗺️ Roadmap

- [x] OpenAI 兼容网关（`/v1/models`、`/v1/chat/completions`、SSE）
- [x] 25 家渠道 + 自定义接入
- [x] 多账号轮换 / 凭证刷新 / 一键签到
- [x] 桌宠形象系统（8 套 × 10 动作、四边贴边）
- [x] 语音回复 6 厂商
- [x] 7 镜像自动更新
- [ ] 渠道健康度面板（失败率 / 延迟 / 剩余额度）
- [ ] 本地用量统计与按模型计费换算
- [ ] 图片 / 语音多模态上游适配
- [ ] 桌面端（Windows / macOS）同协议伴侣进程

---

## 💛 支持作者

<div align="center">

如果这个项目帮你省下了几顿饭钱，欢迎点个 **⭐ Star** —— 这是最实在的支持。

关注快手 **中樂FOXO**，新渠道、新版本第一时间在这里说。

[![Star History Chart](https://api.star-history.com/svg?repos=foxxxxxl/wangguan&type=Date)](https://star-history.com/#foxxxxxl/wangguan&Date)

</div>

---

## 🙏 致谢

渠道清单与部分协议实现参考了这些开源项目：

- **[freellmpool](https://github.com/0xzr/freellmpool)** — 免费模型池目录与路由分类（MIT, Copyright © 2026 0xzr）
- **[aboutme-pets](https://github.com/hunmer/aboutme-pets)** — 桌宠动作素材
- **dsh-our-free-model** — 前端界面与渠道分组设计的来源

也感谢每一个提 Issue、报渠道失效、帮忙补模型名单的人。

---

## ⚠️ 免责声明

- 本项目仅用于 **协议研究与互操作学习**，不提供任何上游服务的访问权限。
- 使用本项目可能违反上游服务的服务条款，**请自行评估风险并承担后果**。
- 本项目不包含、不分发任何第三方应用的代码、资源或签名。
- 上游接口随时可能变更，作者不保证可用性。
- 仓库内 APK 仅供个人测试，请勿用于商业用途。

## 📄 License

[MIT](LICENSE) © foxxxxxl

<div align="center">
<br />

**如果这个 README 帮到了你，别忘了 Star ⭐**

<img src="docs/assets/logo.svg" width="56" alt="FOXO" />

</div>
