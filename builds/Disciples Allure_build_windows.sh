#!/bin/sh
printf '\033c\033]0;%s\a' Disciples Allure
base_path="$(dirname "$(realpath "$0")")"
"$base_path/Disciples Allure_build_windows.x86_64" "$@"
