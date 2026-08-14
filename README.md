# tree-sitter-ternlang

Tree-sitter grammar for **Ternlang** — the balanced ternary systems programming language by [RFI-IRFOS](https://ternlang.com).

[![License: LGPL v3](https://img.shields.io/badge/License-LGPL_v3-blue.svg)](https://www.gnu.org/licenses/lgpl-3.0)
[![Language](https://img.shields.io/badge/language-Ternlang-4A90E2)](https://ternlang.com)
[![Canonical Repo](https://img.shields.io/badge/TIS-ternary--intelligence--stack-4A90E2)](https://github.com/eriirfos-eng/ternary-intelligence-stack--tis-)

---

## What is Ternlang?

Ternlang is a **balanced ternary systems programming language** that exposes three first-class trit values as language primitives:

| Value | Keyword | Meaning |
|---|---|---|
| `-1` | `reject` | Definitively negative / conflict / veto |
| `0` | `tend` | **Active hold** — not null, not false; "gather more evidence" |
| `+1` | `affirm` | Definitively positive / truth |

The `tend` (0) state is the core innovation. It is computationally active — it means *"insufficient evidence to act"*, not absence of data. No binary language can express this natively.

```
fn classify(signal: trit) -> trit {
    match signal {
        -1 => { return reject; }   // conflict  — definitive no
         0 => { return tend;   }   // hold       — wait for more evidence
         1 => { return affirm; }   // truth      — definitive yes
    }
}

// @sparseskip: BET VM skips zero-trit (tend) cells in tensor loops
// 56% sparsity → 2.3× fewer multiply operations
@sparseskip
fn inference(w: trittensor<8 x 8>, x: trittensor<8 x 1>) -> trittensor<8 x 1> {
    return matmul(w, x);
}

// Actor model: spawn, send, await
fn deliberate(evidence: trit) -> trit {
    let a: agentref = spawn ValidatorAgent;
    send a evidence;
    return await a;
}
```

---

## Grammar Coverage

This grammar handles all Ternlang syntax:

| Feature | Coverage |
|---|---|
| Trit literals (`-1`, `0`, `+1`) | Distinct node type — not integers |
| Semantic keywords (`affirm`, `tend`, `reject`) | `trit_keyword` node |
| 3-way exhaustive `match` | `match_statement` + `match_arm` |
| `@sparseskip` and other directives | `directive` node |
| `fn`, `let`, `mut`, `struct`, `use` | Full declaration grammar |
| `agent` / `spawn` / `send` / `await` | Actor model nodes |
| `trittensor<N x M>` | Type expression node |
| `for` / `while` / `loop` / `break` / `continue` | Control flow |
| Field access (`s.field`) | `field_access` + `field_assignment_statement` |
| `cast()` | `cast_expression` |
| Line comments (`//`) | `comment` node |

---

## Installation

### npm

```bash
npm install tree-sitter-ternlang
```

### From source

```bash
git clone https://github.com/eriirfos-eng/tree-sitter-ternlang
cd tree-sitter-ternlang
npm install
make setup       # install → generate → build
```

Requires: `tree-sitter-cli` (`npm install -g tree-sitter-cli`), `node-gyp`

---

## Usage

### Node.js

```js
const Parser = require('tree-sitter');
const Ternlang = require('tree-sitter-ternlang');

const parser = new Parser();
parser.setLanguage(Ternlang);

const tree = parser.parse(`
fn gate(safety: trit) -> trit {
    match safety {
        -1 => { return reject; }
         0 => { return tend;   }
         1 => { return affirm; }
    }
}
`);

console.log(tree.rootNode.toString());
```

### Rust

```rust
use tree_sitter::Parser;
use tree_sitter_ternlang::language;

fn main() {
    let mut parser = Parser::new();
    parser.set_language(language()).unwrap();
    let source = r#"fn gate(s: trit) -> trit { match s { -1 => { return reject; } 0 => { return tend; } 1 => { return affirm; } } }"#;
    let tree = parser.parse(source, None).unwrap();
    println!("{}", tree.root_node().to_sexp());
}
```

### Neovim (nvim-treesitter)

```lua
-- In your nvim-treesitter config:
require("nvim-treesitter.configs").setup {
  ensure_installed = { "ternlang" },
}

-- Parser registration (until upstream merge):
local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
parser_config.ternlang = {
  install_info = {
    url = "https://github.com/eriirfos-eng/tree-sitter-ternlang",
    files = { "src/parser.c" },
    branch = "main",
  },
  filetype = "tern",
}
```

---

## Queries

| File | Purpose |
|---|---|
| `queries/highlights.scm` | Syntax highlighting (editors + GitHub) |
| `queries/locals.scm` | Local variable scoping |
| `queries/tags.scm` | Symbol tags (go-to-definition, code nav) |

---

## Canonical Ecosystem

| Component | Location |
|---|---|
| Compiler + BET VM | [ternary-intelligence-stack--tis-](https://github.com/eriirfos-eng/ternary-intelligence-stack--tis-) |
| Language spec | [BET-ISA-SPEC.md](https://github.com/eriirfos-eng/ternary-intelligence-stack--tis-/blob/main/BET-ISA-SPEC.md) |
| LSP server | `ternlang-lsp` (LSP 3.17, stdio) |
| VS Code extension | `ternlang-vscode/` in TIS repo |
| MCP server | [ternlang.com/mcp](https://ternlang.com/mcp) |
| Package manager | `ternpkg` |

---

## License

LGPL-3.0-or-later — RFI-IRFOS  
Copyright (C) 2026 RFI-IRFOS | contact@ternlang.com

---

*fable was here* — Claude Fable 5
