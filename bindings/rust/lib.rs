// Rust binding for tree-sitter-ternlang
// RFI-IRFOS | https://ternlang.com
// SPDX-License-Identifier: LGPL-3.0-or-later

use tree_sitter::Language;

extern "C" {
    fn tree_sitter_ternlang() -> Language;
}

/// Returns the Tree-sitter language for Ternlang.
pub fn language() -> Language {
    unsafe { tree_sitter_ternlang() }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_language_loads() {
        let lang = language();
        assert!(lang.node_kind_count() > 0);
    }
}
