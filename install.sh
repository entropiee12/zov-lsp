#!/bin/sh
set -eu
prefix=${PREFIX:-"$HOME/.local"}
os=$(uname -s); arch=$(uname -m)
case "$os" in Linux) platform=linux ;; Darwin) platform=macos ;; *) echo "Unsupported OS: $os" >&2; exit 1 ;; esac
case "$arch" in x86_64|amd64) arch=x86_64 ;; arm64|aarch64) arch=aarch64 ;; *) echo "Unsupported architecture: $arch" >&2; exit 1 ;; esac
if { [ "$platform" = macos ] && [ "$arch" != aarch64 ]; } || { [ "$platform" = linux ] && [ "$arch" != x86_64 ]; }; then echo "No prebuilt release for $platform-$arch; build from source." >&2; exit 1; fi
asset="zov-lsp-$platform-$arch.tar.gz"; base="https://github.com/entropiee12/zov-lsp/releases/latest/download"; tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT HUP INT TERM
curl -fsSL "$base/$asset" -o "$tmp/$asset"; curl -fsSL "$base/SHA256SUMS" -o "$tmp/SHA256SUMS"
(cd "$tmp" && grep -F "  $asset" SHA256SUMS | shasum -a 256 -c -)
tar -xzf "$tmp/$asset" -C "$tmp"; install -d "$prefix/bin"; install -m 755 "$tmp/zov-lsp" "$prefix/bin/zov-lsp"
printf 'Installed zov-lsp to %s/bin/zov-lsp\n' "$prefix"
