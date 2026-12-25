LINKS          = ./dotlinks
HOME_CONFIGS   = home
NIXOS_CONFIGS  = nixos
ARCH_CONFIGS   = arch/etc
GPG_CONFIGS    = gpg
BIN_CONFIGS    = bin
HOME_TARGET    = $(HOME)
NIXOS_TARGET   = /etc/nixos
ARCH_TARGET    = /etc
GPG_TARGET     = $(HOME)/.gnupg
BIN_TARGET     = /usr/local/bin
UNI_IGNORE     = ^(\.git|\.stow-local-ignore|LICENSE|.*\.md)
NIXOS_IGNORE   = $(UNI_IGNORE)
ARCH_IGNORE    = $(UNI_IGNORE)

all: help

help:
	@echo "Dotfiles makefile usage:"
	@echo "  home  - Install user configs to ~/"
	@echo "  nixos - Install NixOS configs to /etc/nixos"
	@echo "  arch  - Install Arch configs"
	@echo "  gpg   - Install gpg configs to ~/.gnupg"
	@echo "  bin   - Install bin scripts to /usr/local/bin"
	@echo ""
	@echo "  unhome  - Uninstall user configs"
	@echo "  unnixos - Uninstall NixOS configs"
	@echo "  unarch  - Uninstall Arch configs"
	@echo "  ungpg   - Uninstall gpg configs"
	@echo "  unbin   - Uninstall bin scripts"

home:
	$(LINKS) install $(HOME_CONFIGS) $(HOME_TARGET)

unhome:
	$(LINKS) uninstall $(HOME_CONFIGS) $(HOME_TARGET)

nixos:
	sudo $(LINKS) install $(NIXOS_CONFIGS) $(NIXOS_TARGET) '$(NIXOS_IGNORE)'

unnixos:
	sudo $(LINKS) uninstall $(NIXOS_CONFIGS) $(NIXOS_TARGET) '$(NIXOS_IGNORE)'

arch:
	sudo $(LINKS) install $(ARCH_CONFIGS) $(ARCH_TARGET) '$(ARCH_IGNORE)'

unarch:
	sudo $(LINKS) uninstall $(ARCH_CONFIGS) $(ARCH_TARGET) '$(ARCH_IGNORE)'

gpg:
	$(LINKS) install $(GPG_CONFIGS) $(GPG_TARGET)

ungpg:
	$(LINKS) uninstall $(GPG_CONFIGS) $(GPG_TARGET)

bin:
	sudo $(LINKS) install $(BIN_CONFIGS) $(BIN_TARGET)

unbin:
	sudo $(LINKS) uninstall $(BIN_CONFIGS) $(BIN_TARGET)

.PHONY: all help home unhome nixos unnixos arch unarch bin unbin gpg ungpg
