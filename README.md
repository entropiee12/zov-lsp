# zov-lsp

The language server for [Zov](https://github.com/entropiee12/zov). It provides diagnostics, completion, and hover over JSON-RPC stdio.

## Install

Install the Zov compiler first, then run:

```sh
curl -fsSL https://raw.githubusercontent.com/entropiee12/zov-lsp/main/install.sh | sh
```

This installs the latest stable language server to `~/.local/bin`, checks the SHA-256 checksum, and requires both `zov` and `zov-lsp` on `PATH`. Set `PREFIX=/path` for another install location.

Prebuilt releases support Linux x86_64 and macOS Apple Silicon. Other targets can build from source:

```sh
git clone https://github.com/entropiee12/zov-lsp.git
cd zov-lsp
make ZOV=/path/to/zov/zov ZOV_STD_PATH=/path/to/zov/lib/std
sudo make install
```

Install the [editor extensions](https://github.com/entropiee12/zov-extensions) separately.

## AI usage

The human maintainer designs the language, compiler direction, and related tooling, and reviews changes with a chatbot or coding agent. Agents implement substantial code, tests, and documentation under human direction and review. Review does not establish correctness or production readiness.
