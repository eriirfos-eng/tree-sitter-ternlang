; highlights.scm — Tree-sitter syntax highlighting for Ternlang
; RFI-IRFOS | https://ternlang.com
; SPDX-License-Identifier: LGPL-3.0-or-later

; ─── Comments ─────────────────────────────────────────────────────────────────
(comment) @comment

; ─── Directives ───────────────────────────────────────────────────────────────
; @sparseskip is the flagship BET VM annotation — highlight prominently
(directive) @attribute

; ─── Function definitions ─────────────────────────────────────────────────────
(function_definition
  name: (identifier) @function)

(agent_definition
  name: (identifier) @type)

(struct_definition
  name: (identifier) @type)

; ─── Function calls ───────────────────────────────────────────────────────────
(call_expression
  function: (identifier) @function.call)

; ─── Parameters ───────────────────────────────────────────────────────────────
(parameter
  name: (identifier) @variable.parameter)

; ─── Struct fields ────────────────────────────────────────────────────────────
(struct_field
  name: (identifier) @property)

(field_access
  field: (identifier) @property)

(field_assignment_statement
  field: (identifier) @property)

; ─── Trit literals (THE core primitive — not integers, not booleans) ──────────
; These three values are the entire reason the language exists.
; -1 = reject / conflict
;  0 = tend   / hold (active, not null)
; +1 = affirm / truth
(trit_literal) @constant.builtin

; ─── Semantic trit keywords ───────────────────────────────────────────────────
; affirm / tend / reject — first-class aliases for the three trit states
(trit_keyword) @constant.builtin

; ─── Types ────────────────────────────────────────────────────────────────────
(type_expression) @type.builtin

; ─── Match arms ───────────────────────────────────────────────────────────────
; The three match patterns get the same colour as trit constants
(match_pattern
  (trit_literal) @constant.builtin)

(match_pattern
  (trit_keyword) @constant.builtin)

; Wildcard
(match_pattern) @variable

; ─── Keywords ─────────────────────────────────────────────────────────────────
; Control flow
[
  "if"
  "else"
  "match"
  "for"
  "in"
  "while"
  "loop"
  "break"
  "continue"
  "return"
] @keyword.control

; Declarations
[
  "fn"
  "let"
  "mut"
  "pub"
  "struct"
  "use"
] @keyword.declaration

; Actor model
[
  "agent"
  "spawn"
  "send"
  "await"
  "remote"
  "nodeid"
  "agentref"
] @keyword.coroutine

; Cast
"cast" @keyword.operator

; ─── Operators ────────────────────────────────────────────────────────────────
[
  "+"
  "-"
  "*"
  "=="
  "!="
  "&&"
  "||"
] @operator

[
  "="
  "->"
  "=>"
  "::"
] @punctuation.special

[
  "?"
] @keyword.operator

; ─── Delimiters ───────────────────────────────────────────────────────────────
[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
  "<"
  ">"
] @punctuation.bracket

[
  ","
  ";"
  ":"
  "."
] @punctuation.delimiter

; ─── Literals ─────────────────────────────────────────────────────────────────
(integer_literal) @number
(float_literal) @number.float
(string_literal) @string
(bool_literal) @boolean

; ─── Variables ────────────────────────────────────────────────────────────────
; Let-bound identifiers
(let_statement
  name: (identifier) @variable)

; Assignment targets
(assignment_statement
  target: (identifier) @variable)

; General identifiers (fallback)
(identifier) @variable
