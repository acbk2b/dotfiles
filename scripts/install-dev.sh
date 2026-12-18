#!/bin/bash
set -euo pipefail

if [ "$(uname -s)" = "Darwin" ]; then
	ID="macos"
elif [ -f /etc/os-release ]; then
	. /etc/os-release
fi

DEV_PKGS=(
	bun
	go
	uv
	gopls
	lua-language-server
	prettier
	shfmt
)

# The pi CLI uses Node even when installed with Bun.
case "${ID:-}" in
	macos)
		brew install "${DEV_PKGS[@]}" black node
		;;
	arch)
		yay -Syu --noconfirm --needed "${DEV_PKGS[@]}" nodejs python-black
		;;
	*)
		echo "Development installation only supports macOS and Arch." >&2
		exit 1
		;;
esac

bun add -g --ignore-scripts @earendil-works/pi-coding-agent
