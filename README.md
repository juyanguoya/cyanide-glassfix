# Cyanide glassfix

给 Cyanide-terminus **Beta 9（2.0.11）** 打的小补丁，用来消除打开 **App 资源库 / 文件夹**时那几秒的卡顿和断触。
CI 会自己去 kolbicz/Cyanide-terminus 拉取 `beta-9` 源码、打补丁、编译出**未签名 IPA**，你下载后用 Sideloadly 自签安装。

本仓库只放三样东西：工作流 + 两个补丁 + 本说明，不含 Cyanide 源码。

## 两个版本

- **B（推荐，默认）** `variant-b-skip-applibrary-scan`
  后台修补照常，桌面翻页仍即时换图标；只在 App 资源库/文件夹处于前台时跳过那次“扫遍所有窗口”的操作（日志里 `page=0x0 … elapsed≈4000ms` 那几行）。
  代价：资源库/文件夹里可能有几个图标显示系统原样。桌面不受影响。

- **A（备用）** `variant-a-no-background-loop`
  完全不开后台循环，主题只应用一次。最省电、Cyanide 可以直接关掉；
  代价：个别后建的页面图标可能回退，注销/重启后要重新运行一次 SnowBoard Lite。

改动一共就几行，可以在 `patches/` 里看。

## 怎么用

1. 新建一个**空的私有仓库**（名字随意），把本文件夹里的所有内容放进去并 push。
   （网页端：仓库页 → Add file → Upload files，把 `.github` 和 `patches` 连同 `README.md` 一起拖进去。注意 `.github` 是隐藏目录，用拖拽整个文件夹的方式最稳。）
2. 进 **Actions** 标签页 → 左侧点 **Build Cyanide (glassfix)** → 右边 **Run workflow** → 选版本（默认 B）→ 跑。
3. 跑完（约 10–20 分钟）点进这次运行，底部 **Artifacts** 里下载 `Cyanide-glassfix-…`，解压得到 `Cyanide-2.0.11.ipa`。
4. 用 **Sideloadly** 覆盖安装到你现在这台机：
   - 高级选项里把 **Bundle ID 填成 `com.ng21uyen01.cyanide`**（你现在装的那个），这样是覆盖，不会多出一个 Cyanide。
   - 装前先在 Cyanide 里**关掉 SnowBoard Lite 等实时插件**，再**重启手机**。
5. 打开确认版本仍是 2.0.11，运行一次 SnowBoard Lite 应用主题，进 App 资源库试几次看还卡不卡。

## 说明

- 这是自编译的 **beta 越狱包**，我没法在你手机上预先测试；CI 也可能因为 Xcode 版本等原因需要调一两次才编译通过。编译失败时点开那一步看红色报错即可。
- 补丁只改图标修补的扫描逻辑，不碰内核利用部分。
- 不要升级到 iOS 27.3 或更高，Cyanide 在那些版本用不了。
- 想回官方行为：删掉补丁重新编译，或直接装官方 Beta 9 覆盖。
