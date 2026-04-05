// Node.js binding for tree-sitter-ternlang
// RFI-IRFOS | https://ternlang.com

try {
  module.exports = require("../../build/Release/tree_sitter_ternlang_binding");
} catch (_) {
  module.exports = require("../../build/Debug/tree_sitter_ternlang_binding");
}
