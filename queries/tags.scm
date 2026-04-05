; tags.scm — Tree-sitter ctags-style symbol tags for Ternlang
; Used by GitHub code navigation (go-to-definition, symbol search)
; RFI-IRFOS | https://ternlang.com

; Function definitions
(function_definition
  name: (identifier) @name) @definition.function

; Agent (actor) definitions
(agent_definition
  name: (identifier) @name) @definition.class

; Struct definitions
(struct_definition
  name: (identifier) @name) @definition.class

; Function calls (for reference navigation)
(call_expression
  function: (identifier) @name) @reference.call
