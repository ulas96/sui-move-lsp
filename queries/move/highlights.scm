;; ============================================================================
;; Move Syntax Highlighting - Semantic Grouping
;; ============================================================================
;; Optimized for Tokyonight Night theme with semantic color grouping:
;;
;; COLOR HIERARCHY (Tokyonight Night):
;;   @keyword.*        → Cyan     (Control flow - most prominent)
;;   @function.*       → Magenta  (Functions/methods - very prominent)
;;   @type.*           → Purple   (Types/structs - prominent)
;;   @namespace        → Lt Blue  (Module paths - prominent)
;;   @constant         → Orange   (Constants/numbers - prominent)
;;   @operator         → Lt Blue  (Operators - visible)
;;   @punctuation.*    → Lt Blue  (Delimiters - subtle)
;;   @property         → Cyan/Grn (Fields - moderate)
;;
;; ============================================================================

;; ============================================================================
;; TYPE SYSTEM
;; ============================================================================
(type_parameters) @type
(type_parameter) @type
(type_parameter_identifier) @type
(apply_type) @type
(ref_type) @type
(primitive_type) @type.builtin

;; ============================================================================
;; COMMENTS
;; ============================================================================
(line_comment) @comment
(block_comment) @comment

;; ============================================================================
;; ANNOTATIONS & ATTRIBUTES
;; ============================================================================
(annotation) @attribute
(annotation_item) @attribute

;; ============================================================================
;; CONSTANTS & LITERALS
;; ============================================================================
(constant name: (constant_identifier) @constant)
(constant expr: (num_literal) @number)
((identifier) @constant
 (#match? @constant "^[A-Z][A-Z\\d_]+$"))

;; ============================================================================
;; FUNCTIONS & METHODS
;; ============================================================================

;; Function definitions
(function_definition name: (function_identifier) @function)
(macro_function_definition name: (function_identifier) @function.macro)
(native_function_definition name: (function_identifier) @function)
(usual_spec_function name: (function_identifier) @function)
(function_parameter name: (variable_identifier) @variable.parameter)

;; ============================================================================
;; MODULE SYSTEM & NAMESPACES
;; ============================================================================

;; Module definitions
(module_identity address: (module_identifier) @namespace)
(module_identity module: (module_identifier) @namespace)

;; Function calls
(call_expression (name_expression access: (module_access module: (module_identifier) @namespace)))
(call_expression (name_expression access: (module_access member: (identifier) @function.call)))

;; Macro calls
(macro_call_expression) @function.macro

;; Module imports (use statements)
(use_member member: (identifier) @variable)
(use_module alias: (module_identifier) @namespace)
(use_fun (module_access module: (module_identifier) @namespace))
(use_fun (module_access member: (identifier) @function.call))

;; Generic module access with both module and member
(module_access module: (module_identifier) @namespace member: (identifier) @function.call)

;; Generic function identifier
(function_identifier) @function

;; ============================================================================
;; DATA STRUCTURES
;; ============================================================================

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

;; Special variables
(module_access "$" (identifier) @variable.builtin)
"$" @punctuation.special

;; Labels
(label (identifier) @label)

;; ============================================================================
;; OPERATORS & EXPRESSIONS
;; ============================================================================

;; Expression keywords
(abort_expression) @keyword
(mut_ref) @keyword

;; Operators
(binary_operator) @operator
(unary_op) @operator
"=>" @operator
"@" @operator
"->" @operator
"&" @operator

;; ============================================================================
;; SPECIFICATIONS
;; ============================================================================
(spec_block target: (identifier) @function)
(spec_pragma) @attribute
(spec_condition kind: (condition_kind) @keyword)
(condition_properties) @attribute

;; ============================================================================
;; PUNCTUATION & DELIMITERS
;; ============================================================================

;; Brackets
"(" @punctuation.bracket
")" @punctuation.bracket
"[" @punctuation.bracket
"]" @punctuation.bracket
"{" @punctuation.bracket
"}" @punctuation.bracket

;; Delimiters and special punctuation
"::" @punctuation.delimiter
":" @punctuation.special
"." @operator
"," @punctuation.delimiter
";" @punctuation.delimiter

;; ============================================================================
;; KEYWORDS
;; ============================================================================

;; Control flow and conditionals
"return" @keyword.return
"break" @keyword.return
"continue" @keyword.return
"if" @keyword.conditional
"else" @keyword.conditional
"match" @keyword.conditional
"while" @keyword.repeat
"loop" @keyword.repeat

;; Function and type declarations
"fun" @keyword.function
"struct" @keyword.type
"enum" @keyword.type

;; Module and imports
"module" @keyword
"use" @keyword
"friend" @keyword

;; Modifiers and visibility
"public" @keyword
"package" @keyword
"entry" @keyword
"mut" @keyword
"native" @keyword
"macro" @keyword

;; Other keywords
"pragma" @keyword
"spec" @keyword
"abort" @keyword
"const" @keyword
"let" @keyword
"has" @keyword
"as" @keyword

;; ============================================================================
;; LITERALS (moved for better organization)
;; ============================================================================

(num_literal) @number
(bool_literal) @boolean
(hex_string_literal) @string
(byte_string_literal) @string
(address_literal) @number
