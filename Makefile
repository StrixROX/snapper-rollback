PREFIX    ?= /usr/local
BINDIR    ?= $(PREFIX)/bin

DESTDIR   ?=

-include config.mk

OUT := dist$(BINDIR)/snapper-rollback

.PHONY: default install uninstall

all: $(OUT)

$(OUT): snapper-rollback
	@mkdir -p $(dir $@)
	cp snapper-rollback $@
	chmod 755 $@

clean:
	rm -rf dist

install: all
	cp -r dist/. "$(DESTDIR)/";

uninstall:
	rm "$(DESTDIR)$(BINDIR)/snapper-rollback"

