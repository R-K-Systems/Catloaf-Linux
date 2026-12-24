#!/bin/sh
export LANG=tr_TR.UTF-8
export LC_ALL=tr_TR.UTF-8
export XDG_RUNTIME_DIR=/tmp/runtime-root
mkdir -p "$XDG_RUNTIME_DIR"
chmod 700 "$XDG_RUNTIME_DIR"

# X11 içinde Türkçe Q klavye
if command -v setxkbmap >/dev/null 2>&1; then
  setxkbmap tr
fi

# D-Bus oturumu ile Openbox başlat
if command -v dbus-launch >/dev/null 2>&1; then
  exec dbus-launch --exit-with-session openbox-session
else
  exec openbox-session
fi
