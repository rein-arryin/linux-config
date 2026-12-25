#!/usr/bin/env bash

case "$1" in
    "Shutdown")
        coproc ( systemctl poweroff >/dev/null 2>&1 )
        exit 0
        ;;
    "Restart")
        coproc ( systemctl reboot >/dev/null 2>&1 )
        exit 0
        ;;
esac

printf "Shutdown\0icon\x1fsystem-shutdown\n"
printf "Restart\0icon\x1fsystem-reboot\n"
