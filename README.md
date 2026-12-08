<p align="center">
  <a href="https://zov-lang.pages.dev/about/brand/">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://zov-lang.pages.dev/assets/zovi/white-transparent/zovi-white-transparent-64.png">
      <img src="https://zov-lang.pages.dev/assets/zovi/black-transparent/zovi-black-transparent-64.png" alt="Zovi, the Zov mascot" width="48" />
    </picture><br />View the Zovi brand guide
  </a>
</p>

# zov-lsp

The language server for [Zov](https://github.com/entropiee12/zov). It provides diagnostics, completion, and hover over JSON-RPC stdio.

## Install

Install the Zov compiler first, then run:

```sh
curl -fsSL https://raw.githubusercontent.com/entropiee12/zov-lsp/HEAD/install.sh | sh
```

| Install detail | Value |
| --- | --- |
| Binary location | `~/.local/bin` by default. Override with `PREFIX=/path`. |
| Verification | SHA-256 checksum |
| Prebuilt targets | Linux x86_64 and macOS Apple Silicon |
| Runtime | Both `zov` and `zov-lsp` must be on `PATH`. |

Build from source on other targets:

```sh
git clone https://github.com/entropiee12/zov-lsp.git
cd zov-lsp
make ZOV=/path/to/zov/zov ZOV_STD_PATH=/path/to/zov/lib/std
sudo make install
```

Install the [editor extensions](https://github.com/entropiee12/zov-extensions) separately.

## AI usage

The maintainer directs and reviews the project. AI assists with implementation, tests, and documentation.

See [CONTRIBUTING.md](CONTRIBUTING.md) for contribution and pull request standards.

## License

The zov-lsp source is licensed under [GPL-3.0-only](LICENSE). See [LICENSING.md](LICENSING.md) for scope and third-party notice boundaries.
