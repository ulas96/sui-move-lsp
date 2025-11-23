; Scoping rules for Move (Rust-aligned)

; Function scope
(function_definition
  body: (block) @local.scope)

; Function parameters
(function_parameter
  name: (variable_identifier) @local.definition.parameter)

; Module scope
(module_definition
  (module_body) @local.scope)

; Spec block scope
(spec_block
  body: (spec_body) @local.scope)

; Variable references
(identifier) @local.reference
