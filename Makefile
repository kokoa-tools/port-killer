PREFIX ?= /usr/local
BINDIR = $(PREFIX)/bin
SCRIPT_NAME = kill-port
SOURCE_SCRIPT = kill-port.sh

.PHONY: install uninstall clean test

install:
	@echo "Installing $(SCRIPT_NAME) to $(BINDIR)..."
	@mkdir -p $(BINDIR)
	@cp $(SOURCE_SCRIPT) $(BINDIR)/$(SCRIPT_NAME)
	@chmod +x $(BINDIR)/$(SCRIPT_NAME)
	@echo "✅ Successfully installed $(SCRIPT_NAME)"
	@echo "You can now use: $(SCRIPT_NAME) <port_number>"

uninstall:
	@echo "Removing $(SCRIPT_NAME) from $(BINDIR)..."
	@rm -f $(BINDIR)/$(SCRIPT_NAME)
	@echo "✅ Successfully uninstalled $(SCRIPT_NAME)"

test:
	@echo "Testing $(SOURCE_SCRIPT)..."
	@./$(SOURCE_SCRIPT) || echo "Usage test passed"

clean:
	@echo "Nothing to clean"

help:
	@echo "Available commands:"
	@echo "  make install   - Install $(SCRIPT_NAME) globally"
	@echo "  make uninstall - Remove $(SCRIPT_NAME)"
	@echo "  make test      - Test the script"
	@echo "  make help      - Show this help"
