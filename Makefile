DEST   ?= /usr/local/bin

default:
	$(error Specify a target: install, uninstall)

install: snapper-rollback
	cp snapper-rollback $(DEST)/
	chmod +x $(DEST)/snapper-rollback

uninstall:
	rm $(DEST)/snapper-rollback

