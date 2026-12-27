;选中文本后按 Ctrl+Shift+Z：在 Codex 桌面端开一个新会话，发送提示词：翻译“选中文本”
;做法：先 Ctrl+C 取到选中文本（用完把原剪贴板还原），把提示词写进临时文件，再调用 codex-desktop-relay 技能的 codex_send.ps1 发送
;codex_send.ps1 负责：用 codex:// 深链接预填输入框 → 把 Codex 窗口切到前台 → 按回车 → 确认消息确实发出去了（没发出会补按一次回车）
;发送失败时弹框显示原因；此时消息多半还预填在 Codex 输入框里，手动按一下回车即可
;注意：本脚本会占用 Ctrl+Shift+Z，各软件里的"重做"快捷键在脚本运行期间失效



#Requires AutoHotkey v2.0 ;我的AutoHotkey是2.0版本的，v2和v1语法不同，所以写上这么一句，如果使用v1解释器运行该脚本那么会报错
#SingleInstance Force ;同一脚本只允许一个实例在运行，重复运行时用新实例替换旧实例，不弹询问框
#NoTrayIcon ;运行该脚本时不显示托盘图标

relay := EnvGet("USERPROFILE") "\.claude\skills\codex-desktop-relay\scripts\codex_send.ps1" ;发送脚本
msgFile := A_Temp "\codex_translate_msg.txt" ;提示词临时文件（避免把含引号、换行的文本塞进命令行）
errFile := A_Temp "\codex_translate_err.txt" ;发送脚本的错误输出

^+z::{
    saved := ClipboardAll() ;备份剪贴板
    A_Clipboard := ""
    Send("^c") ;AHK 发送时会临时松开物理按住、但不在发送串里的 Shift，所以发出去的就是 Ctrl+C
    text := ClipWait(1) ? A_Clipboard : ""
    A_Clipboard := saved ;还原剪贴板
    saved := ""
    text := Trim(text, " `t`r`n")
    if (text = "") {
        ToolTip("没有选中文本")
        SetTimer(() => ToolTip(), -1500)
        return
    }
    if !FileExist(relay) {
        MsgBox("找不到发送脚本：`n" relay, "Codex 翻译")
        return
    }
    KeyWait("Ctrl", "T2") ;等 Ctrl、Shift 松开，免得发送脚本按回车时变成 Ctrl+Enter / Shift+Enter
    KeyWait("Shift", "T2")

    try FileDelete(msgFile)
    FileAppend("翻译为简体中文“" text "”", msgFile, "UTF-8-RAW")
    try FileDelete(errFile)
    ;codex_send.ps1 出错时直接写进程的 stderr（[Console]::Error），这里在同一进程里把它接到 StringWriter 上，再存进 errFile
    ps := 'powershell -NoProfile -ExecutionPolicy Bypass -Command "'
        . '$e=New-Object IO.StringWriter;[Console]::SetError($e);'
        . 'try{& ' "'" relay "'" ' send ([IO.File]::ReadAllText(' "'" msgFile "'" ',[Text.Encoding]::UTF8));$c=$LASTEXITCODE}catch{$e.WriteLine($_);$c=1};'
        . '[IO.File]::WriteAllText(' "'" errFile "'" ',$e.ToString(),[Text.Encoding]::UTF8);exit $c"'
    code := RunWait(ps, , "Hide")
    if code {
        err := FileExist(errFile) ? FileRead(errFile, "UTF-8") : ""
        MsgBox("发送失败（退出码 " code "）：`n`n" err, "Codex 翻译")
    }
}
