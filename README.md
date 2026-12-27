# ahk-toolbox

一组可分别运行的 Windows 键盘快捷键和图片整理脚本。

安装 AutoHotkey v2，下载仓库后双击所需的 `.ahk` 文件。全局键位映射可能互相影响，按使用场景选用。

| 脚本 | 热键 | 作用 |
| --- | --- | --- |
| Alt+Tab只在最近两个窗口切换.ahk | Alt+Tab | 在最近两个窗口间切换，长按只切一次 |
| PrtSc映射为Win+PrtSc.ahk | PrtSc | 发送 Win+PrtSc，调用系统截图 |
| 空格方向键映射为鼠标滚轮.ahk | 空格、↓、→、↑ | 前三个向下滚一格，↑ 向上滚一格 |
| mpvnet 长按右方向键三倍速播放.ahk | → | 在 mpv.net 中长按 0.3 秒发送 `]`，松开发送 `\`，短按仍快进 |
| Mac键位映射为Windows键位.ahk | Ctrl+方向键，可加 Shift，Win、Alt | 左右上下分别映射到 Home、End、PgUp、PgDn，互换 Win 和 Alt |
| Ctrl+Shift+Z 选中文本发给Codex翻译.ahk | Ctrl+Shift+Z | 将选中文本发送到 Codex 新会话翻译为简体中文，占用原重做快捷键 |
| ImageGlass 按1待收藏、按2待处理.ahk | 1、2 | 在 ImageGlass 中取当前图片路径，分别创建待收藏、待处理快捷方式 |
| 整理[ 收藏 ]文件夹.ahk | 双击运行 | 递归将收藏夹中快捷方式的创建、修改、访问时间同步为目标文件的时间 |

mpv.net 需将 `]`、`\` 分别绑定到三倍速和恢复原速。ImageGlass 需支持 Ctrl+L 复制路径。两款应用的窗口类名随版本变化，可用 Window Spy 核对脚本中的 `#HotIf` 条件。

翻译脚本需安装 Codex 桌面端及第三方 `codex-desktop-relay`，默认调用 `%USERPROFILE%\.claude\skills\codex-desktop-relay\scripts\codex_send.ps1`。位置不同时修改脚本顶部的 `relay`。

两份图片脚本默认使用用户目录 `Pictures` 下的 `待收藏`、`待处理`、`收藏`。如需修改，在脚本旁新建 UTF-16 LE（带 BOM）的 `paths.local.ini`，在 `[Folders]` 节下分别写入 `Pending=目录`、`Process=目录`、`Favorites=目录`，每行一个绝对路径。
