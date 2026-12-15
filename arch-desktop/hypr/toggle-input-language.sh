#!/usr/bin/env bash
set -euo pipefail

# The group's default IM remembers the selected language even while English is
# active. SetCurrentIM selects and activates the other language in one operation.
group=$(fcitx5-remote --check -q)
language=$(busctl --user --auto-start=no --json=short call org.fcitx.Fcitx5 \
    /controller org.fcitx.Fcitx.Controller1 FullInputMethodGroupInfo s "$group" \
    | jq -er '.data[1]')
case "$language" in
    mozc) next=hangul ;;
    *) next=mozc ;;
esac
fcitx5-remote --check -s "$next"
