# zov-lsp

The language server for [Zov](https://github.com/entropiee12/zov). It implements JSON-RPC over stdio and provides diagnostics, completion, and hover. Install the Zov compiler separately; the server invokes `zov --check` from `PATH` for diagnostics.

## Build

Build and install [Zov](https://github.com/entropiee12/zov) first, then:

```sh
git clone https://github.com/entropiee12/zov-lsp.git
cd zov-lsp
make ZOV=/path/to/zov/zov ZOV_STD_PATH=/path/to/zov/lib/std
make test ZOV=/path/to/zov/zov ZOV_STD_PATH=/path/to/zov/lib/std
sudo make install
```

The compiled `zov-lsp` must be on `PATH` beside `zov` for editor integrations. Set `ZOV_STD_PATH` if the compiler's standard library is not installed under its normal prefix. `PREFIX` defaults to `/usr/local`.

The [editor extensions](https://github.com/entropiee12/zov-extensions) are maintained separately. This source was moved from the Zov compiler repository.

## AI usage

The human maintainer designs the language, compiler direction, and related tooling, and reviews changes with a chatbot or coding agent. Agents implement substantial code, tests, and documentation under human direction and review. Review does not establish correctness or production readiness.
