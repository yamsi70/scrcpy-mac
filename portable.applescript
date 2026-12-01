try
    set appPath to POSIX path of (path to me)
    set resourcesPath to appPath & "Contents/Resources/"
    set runCommand to "case $(/usr/bin/uname -m) in arm64) archdir=arm ;; x86_64) archdir=intel ;; *) exit 1 ;; esac; dir=" & quoted form of resourcesPath & "$archdir; export PATH=\"$dir:/usr/bin:/bin:/usr/sbin:/sbin\"; export ADB=\"$dir/adb\"; export SCRCPY_SERVER_PATH=\"$dir/scrcpy-server\"; exec \"$dir/scrcpy\" --keyboard=uhid >/dev/null 2>&1"
    do shell script runCommand
on error
    display dialog "태블릿 연결을 확인해 주세요. USB 디버깅을 켜고, 태블릿의 연결 허용 요청을 승인한 다음 다시 실행해 주세요." buttons {"확인"} default button "확인" with title "scrcpy 실행 실패" with icon caution
end try
