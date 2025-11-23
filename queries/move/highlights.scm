;; Highlights file for Move - Standard Neovim capture groups

;; Types
(type_parameters) @type
(type_parameter) @type
(type_parameter_identifier) @type
(apply_type) @type
(ref_type) @type
(primitive_type) @type.builtin

;; Comments
(line_comment) @comment
(block_comment) @comment

;; Annotations
(annotation) @attribute
(annotation_item) @attribute

;; Constants
(constant name: (constant_identifier) @constant)
(constant expr: (num_literal) @number)
((identifier) @constant
 (#match? @constant "^[A-Z][A-Z\\d_]+$"))

;; Function definitions
(function_definition name: (function_identifier) @function)
(macro_function_definition name: (function_identifier) @function.macro)
(native_function_definition name: (function_identifier) @function)
(usual_spec_function name: (function_identifier) @function)
(function_parameter name: (variable_identifier) @variable.parameter)

;; Module definitions
(module_identity address: (module_identifier) @punctuation.delimiter)
(module_identity module: (module_identifier) @punctuation.delimiter)

;; Function calls
(call_expression (name_expression access: (module_access module: (module_identifier) @punctuation.delimiter)))
(call_expression (name_expression access: (module_access member: (identifier) @function)))

(label (identifier) @label)

;; Macro calls
(macro_call_expression) @function.macro

;; Literals
(num_literal) @number
(bool_literal) @boolean
(hex_string_literal) @string
(byte_string_literal) @string
(address_literal) @number

;; Uses
(use_member member: (identifier) @variable)
(use_module alias: (module_identifier) @punctuation.delimiter)
(use_fun (module_access module: (module_identifier) @punctuation.delimiter))
(use_fun (module_access member: (identifier) @function))

(function_identifier) @function

;; Structs
(struct_definition name: (struct_identifier) @type)
(ability) @attribute
(field_annotation field: (field_identifier) @property)
(field_identifier) @property

;; Enums
(enum_definition name: (enum_identifier) @type)
(variant variant_name: (variant_identifier) @constructor)

;; Packs
(pack_expression (name_expression access: (module_access) @constructor))

;; Unpacks
(bind_unpack (name_expression) @type)
(module_access "$" (identifier) @variable.builtin)
"$" @punctuation.special

(module_access module: (module_identifier) @punctuation.delimiter member: (identifier) @constructor)

(abort_expression) @keyword
(mut_ref) @keyword

;; Operators
(binary_operator) @operator
(unary_op) @operator
"=>" @operator
"@" @operator
"->" @operator

;; Specs
(spec_block target: (identifier) @function)
(spec_pragma) @attribute
(spec_condition kind: (condition_kind) @keyword)
(condition_properties) @attribute

;; Punctuation
"(" @punctuation.bracket
")" @punctuation.bracket
"[" @punctuation.bracket
"]" @punctuation.bracket
"{" @punctuation.bracket
"}" @punctuation.bracket

"::" @punctuation.delimiter
":" @none
"." @punctuation.delimiter
"," @punctuation.delimiter
";" @punctuation.delimiter

;; Source Language Keywords
"pragma" @keyword
"fun" @keyword
"return" @keyword
"if" @keyword
"else" @keyword
"while" @keyword
"native" @keyword
"struct" @keyword
"use" @keyword
"public" @keyword
"package" @keyword
"spec" @keyword
"module" @keyword
"abort" @keyword
"const" @keyword
"let" @keyword
"has" @keyword
"as" @keyword
"&" @keyword
"friend" @keyword
"entry" @keyword
"mut" @keyword
"macro" @keyword
"enum" @keyword
"break" @keyword
"continue" @keyword
"loop" @keyword
"match" @keyword
