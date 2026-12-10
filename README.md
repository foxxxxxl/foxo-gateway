<div align="center">
<img src="docs/assets/banner.svg" width="100%" alt="FOXO Gateway" />

# FOXO Gateway

**把 25 家 AI 渠道的免费额度，收进一个 `http://127.0.0.1:8765/v1`。**

一个 App 把手机变成 OpenAI 兼容网关：协议翻译、流式转换、多账号轮换、一键签到全在设备内完成，
请求从你的手机直发厂商，**不经过任何第三方服务器**。另附一只会动会说话的桌宠。

[![Release](https://img.shields.io/badge/release-3.5-6C5CE7?style=flat-square&logo=android&logoColor=white)](https://github.com/foxxxxxl/foxo-gateway/releases)
[![Android](https://img.shields.io/badge/Android-7.0%2B-3DDC84?style=flat-square&logo=android&logoColor=white)](#快速开始)
[![License](https://img.shields.io/badge/license-MIT-2F80ED?style=flat-square)](LICENSE)

</div>

---

## 为什么做这个

各家 AI 平台都在送免费额度，但接口格式、鉴权方式、模型命名各不相同，
写代码时要么挨个适配，要么买一个中转站把 Key 交给别人。

FOXO 走第三条路：**在手机上把协议统一掉**，对外只暴露一个标准 OpenAI 接口。
你的 Key、Cookie、Token 全程留在设备里，请求由手机直接发给上游，
没有中转、没有日志、没有第三方能看到你的对话内容。

---

## 界面预览

| 首页 | 白嫖渠道 | 服务商 |
| :---: | :---: | :---: |
| <img src="docs/screenshots/01_home.png" width="220" /> | <img src="docs/screenshots/02_free.png" width="220" /> | <img src="docs/screenshots/04_prov.png" width="220" /> |

| 桌宠管理 | 模型库 | 网关 |
| :---: | :---: | :---: |
| <img src="docs/screenshots/11_petmanage.png" width="220" /> | <img src="docs/screenshots/12_modellib.png" width="220" /> | <img src="docs/screenshots/14_gateway.png" width="220" /> |

<details>
<summary>更多截图（网关运行 / 运行概况 / 功能拼图）</summary>

| 网关运行 | 网关详情 | 运行概况 |
| :---: | :---: | :---: |
| <img src="docs/screenshots/07_gw.png" width="220" /> | <img src="docs/screenshots/08_gw2.png" width="220" /> | <img src="docs/screenshots/13_stats.png" width="220" /> |

<img src="docs/screenshots/15_features.png" width="640" alt="功能拼图" />

</details>

---

## 核心能力

- **25 个内置渠道**，覆盖免登录直连、免费额度、供应商账号三类，装好即用一部分，其余填 Key 或登录即可
- **本地 OpenAI 兼容网关**，标准 `/v1/chat/completions`，支持流式（SSE）与非流式
- **多账号 / 多模型轮换**，失败自动切下一个上游，避免单个额度打满就断供
- **模型库统一管理**，勾选哪些模型暴露给网关，按分组搜索过滤
- **一键签到**，支持的渠道在 App 内直接领每日额度
- **桌宠**：8 套形象、71 段动画，贴边悬挂、调大小、语音回复，可作为网关的对话入口
- **静默自动更新**，从 `foxo_version.json` 检查，7 条镜像自动回退

---

## 快速开始

1. 从 [Releases](https://github.com/foxxxxxl/foxo-gateway/releases) 下载 APK 安装（Android 7.0+，约 149 MB）。
2. 打开 **「白嫖」** 页添加渠道：免登录的直接选模型用；额度型填 Key；供应商账号直接登录。
3. 到 **「选模型」** 勾选要暴露的模型，再到 **「网关」** 点启动。
4. 在任意 OpenAI 兼容客户端里填 Base URL 和 Key：

```http
http://127.0.0.1:8765/v1
Authorization: Bearer wb-local
```

验证一下：

```bash
curl http://127.0.0.1:8765/v1/models \
  -H "Authorization: Bearer wb-local"
```

```bash
curl http://127.0.0.1:8765/v1/chat/completions \
  -H "Authorization: Bearer wb-local" \
  -H "Content-Type: application/json" \
  -d '{"model":"<模型库里的 ID>","messages":[{"role":"user","content":"你好"}]}'
```

同局域网的电脑把 `127.0.0.1` 换成手机 IP 即可（手机与电脑需在同一 Wi-Fi）。

---

## 渠道

25 个内置渠道，按登录方式分三组（以 App 内实际显示为准）。

### 🟣 免登录直连（7）

装好即用，无需注册或填 Key：

| 渠道 | 说明 |
| :--- | :--- |
| BlockRun | 免登录模型池 |
| OVHcloud | OVH 免费推理额度 |
| LLM7 | 社区免费接口 |
| Kilo | Kilo Code 免费池 |
| Pollinations | 无需 Key 的文本生成 |
| free.ai | 免费额度池 |
| AI Horde | 分布式社区推理 |

### 🔵 免费额度（11）

注册后填 API Key 或登录，用平台送的免费额度：

| 渠道 | 说明 |
| :--- | :--- |
| 书生端砚 | 上海 AI Lab 开放平台 |
| Agnes | Agnes AI 免费额度 |
| 魔搭 | ModelScope 模型服务 |
| TokenRouter | 多模型路由 |
| AMD | AMD 开发者免费额度 |
| 商汤 | SenseNova 开放接口 |
| Cline | Cline 提供的免费池 |
| 硅基流动 | SiliconFlow 免费模型 |
| 云翼AI | 免费额度池 |
| OpenRouter | 聚合多家模型 |
| Gemini | Google Gemini 免费层 |

### 🟢 供应商账号（7）

用已有账号登录，App 自动拉取该账号可用的模型：

| 渠道 | 说明 |
| :--- | :--- |
| TRAE | 字节 AI IDE 账号 |
| Loomy | 供应商账号登录 |
| LobsterAI | 供应商账号登录 |
| Qoder | 阿里云 AI IDE 账号 |
| Qoder 中国版 | 国内站账号 |
| MiniMax Code | MiniMax 编程账号 |
| ZCode | 供应商账号登录 |

此外，**「自定义」** 支持接入任意 OpenAI 兼容接口，填 Base URL + Key 即可，方便把自建服务也纳进来。

---

## 桌宠

一只住在手机桌面上的小动物，可以贴边悬挂、拖动、调大小，点开就能聊天。

- **8 套形象**：DeepSeek / GPT / Claude / Gemini / Qwen / GLM / Grok / Kimi
- **71 段动画**：待机、走动、说话、拖拽、碰边反弹等
- **交互**：点击说话、语音回复、四边撞边反弹、甩动惯性
- **双模式**：可直接聊，也可作为本地网关的前端入口
- 在 **「桌宠管理」** 页切换形象、调大小、开关悬浮窗

<details>
<summary>桌宠管理界面</summary>

<img src="docs/screenshots/11_petmanage.png" width="360" alt="桌宠管理" />

</details>

---

## 网关 API

网关跑在 `127.0.0.1:8765`，Key 固定为 `wb-local`（本地使用，防的是别的 App 乱调，不是鉴权）。

| 端点 | 说明 |
| :--- | :--- |
| `GET /v1/models` | 列出当前暴露的全部模型 |
| `POST /v1/chat/completions` | 聊天补全，支持 `stream: true` |
| `GET /v1/health` | 网关健康状态 |

设置里的 **「网关」** 页可以看到运行状态、端口、密钥与局域网地址，并可一键复制配置。

---

## 自动更新

App 启动 3 秒后静默检查 `foxo_version.json`，按 `versionCode` 判断是否有新版本。
7 条镜像地址依次回退，全部失败才提示「连不上」，不会打扰正常使用。
更新清单与本项目源码是**两个仓库**：本项目（`foxxxxxl/foxo-gateway`）放源码与文档，
更新清单（`foxxxxxl/foxxooooooooo`）只放 `foxo_version.json` / `freebuff.json`。

---

## 源码结构

```
FOXO/
├── app/
│   ├── AndroidManifest.xml          # 二进制 AXML
│   ├── assets/index.html            # 单文件前端（约 520 KB）
│   ├── classes.dex                  # 完整 dex
│   └── smali/com/nbasdws/zjsj/      # 后端源码（80 个 .smali）
├── java/com/nbasdws/zjsj/           # 新增原生类 Java 源（6 个）
│   ├── FileApi.java                 # 目录列举 / 文件读取
│   ├── PermApi.java                 # 权限状态
│   ├── AutoRoute.java               # 自动路由
│   ├── KeepAwake.java               # 屏幕常亮
│   ├── Notif.java                   # 通知
│   └── NotifReq.java                # 通知请求
├── scripts/                         # 构建脚本（Python）
│   ├── build_smali.py               # smali → classes.dex
│   ├── build_dex.py                 # Java → classes_add.dex
│   ├── repack.py                    # 组装并签名 APK
│   └── axml_ver.py / add_perm.py / jscheck.py / strip_chat.py
├── docs/                            # 截图与素材
├── foxo_version.json                # 自动更新元数据
├── BUILD.md                         # 构建说明
└── LICENSE
```

后端以 **smali** 形式提供 —— 这是从已发布 APK 反编译出的真实实现，可直接汇编回 dex，
因此这份仓库能重建出功能一致的 APK，而不只是界面。
所有 Key / Cookie / Token 只存在本机 `localStorage`，仓库不含任何可用凭证。

---

## 构建

完整步骤见 [BUILD.md](BUILD.md)。简要流程：

```bash
python scripts/build_smali.py     # smali → app/classes.dex
python scripts/build_dex.py       # Java → classes_add.dex（如需原生能力）
python scripts/repack.py          # 组装底包 + 签名 → FOXO_3.5.apk
```

需自备：底包 APK、Android SDK（build-tools 34）、Java 21、签名 keystore。
签名信息通过环境变量 `FOXO_KEYSTORE` / `FOXO_KEY_ALIAS` / `FOXO_KS_PASS` 提供，不写进仓库。

---

## 安全与隐私

- **不中转**：请求由手机直发上游厂商，没有中间服务器
- **不上传凭证**：Key / Cookie / Token 存在本机 `localStorage`，不随更新或统计上传
- **本地网关**：默认只监听 `127.0.0.1`，Key `wb-local` 仅用于防止本机其他 App 误调
- **源码可审**：后端 smali 与前端单文件都在仓库里，可自行核对网络行为

---

## FAQ

**需要 root 吗？**
不需要。网关完全在普通进程里跑。桌宠悬浮窗需要「显示在其他应用上层」权限；
若要跨应用操控才需要无障碍服务，均为可选。

**免费额度会过期吗？**
取决于各上游平台，App 不保证可用性。某个渠道失效时在「白嫖」页禁用或删掉即可。

**为什么 v3.5 移除了内置对话页？**
对话交给 Cherry Studio / ChatBox / IDE 插件等更专业的客户端体验更好，
FOXO 专注做好「把免费渠道汇聚成本地网关」这一件事。桌宠自身的聊天浮层仍保留。

**电脑能用吗？**
可以。手机和电脑连同一 Wi-Fi，把 Base URL 里的 `127.0.0.1` 换成手机 IP。
需要手机保持亮屏或关闭电池优化，避免后台网关被系统杀掉。

**某渠道一直报 401 / 403？**
先确认 Key 或登录态有效；魔搭 403 通常是账号未绑定阿里云，与 App 无关。

---

## 版本

当前 **v3.5**（versionCode 379）：移除内置全屏对话页，聚焦本地网关；
渠道扩充至 25 个；桌宠管理、模型库、网关状态页独立成页。

更早版本见 [Releases](https://github.com/foxxxxxl/foxo-gateway/releases)。

---

## 致谢

- [freellmpool](https://github.com/0xzr/freellmpool) — 免费模型池目录与路由分类
- [crosspet](https://github.com/lokicorvus/crosspet) — 桌宠参考
- dsh-our-free-model — 前端界面与渠道分组来源

## 免责声明

本项目仅用于协议研究与互操作学习，不提供任何上游服务的访问权限。
使用本项目可能违反上游服务条款，请自行评估风险。上游接口随时可能变更，不保证可用性。
仓库内 APK 仅供个人测试，请勿用于商业用途。

**License:** [MIT](LICENSE) © foxxxxxl
