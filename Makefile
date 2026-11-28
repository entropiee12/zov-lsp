ZOV ?= zov
PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin

all: zov-lsp

zov-lsp: main.zov
	$(ZOV) main.zov -o $@

test: zov-lsp
	@command -v python3 >/dev/null || { echo "python3 is required"; exit 1; }
	@command -v zov >/dev/null || { echo "zov must be on PATH for diagnostics"; exit 1; }
	@tmp=$$(mktemp -d); trap 'rm -rf "$$tmp"' EXIT HUP INT TERM; python3 tests/lsp_protocol.py "$$tmp" "$$(pwd)/zov-lsp" "$$(pwd)/tests/fixture.zov"

install: zov-lsp
	install -d "$(BINDIR)"
	install -m 755 zov-lsp "$(BINDIR)/zov-lsp"

clean:
	rm -f zov-lsp

.PHONY: all test install clean
