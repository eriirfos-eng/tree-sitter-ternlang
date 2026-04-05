; locals.scm — Tree-sitter local variable scoping for Ternlang
; RFI-IRFOS | https://ternlang.com

; ─── Scopes ───────────────────────────────────────────────────────────────────
(source_file) @local.scope
(function_definition) @local.scope
(agent_definition) @local.scope
(block) @local.scope

; ─── Definitions ──────────────────────────────────────────────────────────────
(function_definition
  name: (identifier) @local.definition.function)

(agent_definition
  name: (identifier) @local.definition.type)

(struct_definition
  name: (identifier) @local.definition.type)

(parameter
  name: (identifier) @local.definition.parameter)

(let_statement
  name: (identifier) @local.definition.var)

; ─── References ───────────────────────────────────────────────────────────────
(identifier) @local.reference
