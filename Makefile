# AsahikawaProcon-Server Makefile
# Cross-platform build automation

.PHONY: build clean rebuild help

# Build the project in build directory
build:
	@echo "Building AsahikawaProcon-Server..."
	@mkdir -p build
	@cd build && qmake ../src/AsahikawaProcon-Server.pro
	@cd build && make
	@echo "Build completed!"

# Clean build directory
clean:
	@echo "Cleaning build directory..."
	@rm -rf build
	@echo "Clean completed"

# Clean and rebuild
rebuild: clean build

# Show help
help:
	@echo "AsahikawaProcon-Server Makefile"
	@echo ""
	@echo "Usage: make [target]"
	@echo ""
	@echo "Targets:"
	@echo "  build   - Build the project (default)"
	@echo "  clean   - Clean build directory"
	@echo "  rebuild - Clean and rebuild"
	@echo "  help    - Show this help message"