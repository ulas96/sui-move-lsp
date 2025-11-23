; Code folding for Move

; Function bodies
(function_definition
  body: (block) @fold)

; Module bodies
(module_definition
  (module_body) @fold)

; Blocks
(block) @fold

; Spec blocks
(spec_block
  body: (spec_body) @fold)

; Multi-line comments
(block_comment) @fold
