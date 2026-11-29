PREFIX ?= $(HOME)/.local
BINDIR ?= $(PREFIX)/bin
CACHE_DIR ?= $(HOME)/.config/termux-launcher

SCRIPTS := termux_launcher termux_opener

.PHONY: install uninstall clean-cache lint

install:
	mkdir -p $(BINDIR)
	install -m 755 $(SCRIPTS) $(BINDIR)/

uninstall:
	rm -f $(addprefix $(BINDIR)/,$(SCRIPTS))

clean-cache:
	rm -rf $(CACHE_DIR)

lint:
	shellcheck -s sh $(SCRIPTS)
