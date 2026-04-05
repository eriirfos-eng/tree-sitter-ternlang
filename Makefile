# Makefile — tree-sitter-ternlang
# RFI-IRFOS | https://ternlang.com

.PHONY: generate build test clean

# Generate src/parser.c from grammar.js (requires tree-sitter-cli)
generate:
	tree-sitter generate

# Build the native Node.js binding
build: generate
	node-gyp build

# Run the test suite
test:
	tree-sitter test

# Parse a file and display the syntax tree
parse:
	tree-sitter parse $(FILE)

# Highlight a file
highlight:
	tree-sitter highlight $(FILE)

# Install dependencies
install:
	npm install

clean:
	rm -rf build/ src/parser.c src/grammar.json node_modules/

# Full setup for first-time contributors
setup: install generate build
	@echo "tree-sitter-ternlang ready."
