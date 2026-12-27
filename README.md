# 广汽本田 · iPhone 桌面小组件（含 .ipa 打包工程）

一个可直接编译出 `.ipa` 的完整 iOS 工程：主 App（说明页）+ WidgetKit 小组件扩展（中号 4×2、小号 2×2）。

## 工程结构

```
GACHondaWidget/
├─ project.yml                     # XcodeGen 工程描述（不用手写 pbxproj）
├─ make-ipa.sh                     # Mac 上一键出 ipa
├─ .github/workflows/build-ipa.yml # 云端 Mac 自动编译并上传 ipa
├─ App/                            # 主 App：GACHondaApp.swift / ContentView.swift / Assets
├─ Widget/                         # 小组件：GACHondaWidget.swift / GACHondaWidgetBundle.swift
└─ Support/                        # 生成后的 Info.plist（xcodegen 自动写）
```

---

## 路线 A：没有 Mac，用 GitHub 云端编译（推荐）

1. 登录 GitHub → 右上角 **+ → New repository** → 名字随意（如 `gac-honda-widget`）→ Private/Public 都行 → Create。
2. 上传本文件夹里的**全部内容**（注意 `.github` 目录必须一起上传，否则不会自动编译）。
   - 网页端：Add file → Upload files，把 `App`、`Widget`、`project.yml`、`.github` 等一起拖进去。网页上传有时会漏掉以点开头的文件夹，最稳的是用 GitHub Desktop 或命令行：
     ```
     git init && git add . && git commit -m "init"
     git remote add origin https://github.com/<你的账号>/gac-honda-widget.git
     git push -u origin main
     ```
3. 推送后自动开始编译；也可以进 **Actions → Build IPA → Run workflow** 手动触发。
4. 约 5–8 分钟跑完，在该次运行页面底部 **Artifacts** 下载 `GACHondaWidget-ipa`，解压得到 **GACHondaWidget.ipa**。

## 路线 B：有 Mac + Xcode

```
chmod +x make-ipa.sh && ./make-ipa.sh
```

或者 `xcodegen generate` 后打开 `GACHondaWidget.xcodeproj`，选真机 → Signing 里选自己的 Team → Product → Archive → Distribute App → Custom → Copy App，自行压成 ipa。

---

## 安装到 iPhone

ipa 是**未签名**的，需要本机用 Apple ID 重签安装，三种常用方式：

| 工具 | 平台 | 说明 |
| --- | --- | --- |
| Sideloadly | Win / Mac | 数据线连 iPhone，拖入 ipa，填 Apple ID，Start，输入密码和双重验证 |
| AltStore | Win / Mac | 装好 AltServer 后同 Wi-Fi 无线安装，可自动续签 |
| TrollStore | 仅 iOS 14.0–16.6.1 等特定版本 | 无需签名，永久有效 |

**签名时长**：免费 Apple ID 签的 App **7 天过期**，过期重签一次即可（AltStore 可自动续签）；付费开发者账号为 1 年。免费账号同时最多装 3 个自签 App。

## 改数据

打开 `Widget/GACHondaWidget.swift`，顶部：

```swift
static let sample = CarSnapshot(
    model: "我的雅阁",      // 顶部右侧车型名
    rangeKm: 486,           // 剩余续航
    fuelPercent: 68,        // 油量百分比
    fuelLabel: "油量",      // 电车改成 "电量"
    nextServiceKm: 1280,    // 距下次保养公里数
    serviceProgress: 0.72   // 保养进度 0~1，画细红条
)
```

改完重新跑一次编译（或 Mac 上 Cmd+R 重装）。

## 两点必须知道的限制

1. **数据不是实时的**。广汽本田官方 App 没有对外车辆数据接口，工程里用的是本地示例数据。要真接车辆数据，需要广汽本田车联网开放平台权限，或在 App 内登录后调用其私有接口（不稳定、随时可能失效）。
2. **小组件点击不能直接拉起广汽本田 App**。iOS 限制：Widget 只能通过 URL Scheme 打开目标 App，需要知道并注册广汽本田的 scheme；工程里没写死，避免点击无反应。

## 图标

`App/Assets.xcassets/AppIcon.appiconset/AppIcon.png` 是 1024×1024 品牌红底 + 白色 H 标，直接替换同名文件即可换图标。
