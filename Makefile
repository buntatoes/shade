.PHONY: build run test install clean

PREFIX ?= $(HOME)/.local
HLC ?= hlc
OPT ?= -O2
BIN := build/shade

build:
	@mkdir -p build
	$(HLC) build $(OPT) -o $(BIN)

run: build
	./$(BIN)

test:
	$(HLC) test -I src tests/shade_test.hln
	$(HLC) test -I src tests/shade_core_bugs_test.hln
	$(HLC) test -I src tests/shade_render_bugs_test.hln

install: build
	@mkdir -p $(PREFIX)/bin $(PREFIX)/share/applications $(PREFIX)/share/icons/hicolor/scalable/apps
	cp $(BIN) $(PREFIX)/bin/shade.new
	chmod +x $(PREFIX)/bin/shade.new
	mv -f $(PREFIX)/bin/shade.new $(PREFIX)/bin/shade
	cp assets/shade.desktop $(PREFIX)/share/applications/shade.desktop
	cp assets/shade.svg $(PREFIX)/share/icons/hicolor/scalable/apps/shade.svg
	@command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache -f -t $(PREFIX)/share/icons/hicolor >/dev/null 2>&1 || true

clean:
	rm -rf build
