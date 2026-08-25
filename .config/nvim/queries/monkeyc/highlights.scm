; extends

(comment) @comment

(string) @string
(escape_sequence) @string.escape

(number) @number
(symbol) @constant
[
  (true)
  (false)
] @boolean
(null) @constant.builtin

(class_declaration
  name: (identifier) @type)

(function_declaration
  name: (identifier) @function)

(method_definition
  name: (property_identifier) @function.method)

(call_expression
  function: (identifier) @function.call)

(call_expression
  function: (member_expression
    property: (property_identifier) @function.method.call))

(variable_declarator
  name: (identifier) @variable)

(field_definition
  property: (property_identifier) @property)

(type
  (identifier) @type)

(type_null) @type
(type_identifier) @type

[
  "and"
  "as"
  "break"
  "case"
  "catch"
  "class"
  "const"
  "continue"
  "default"
  "do"
  "else"
  "extends"
  "final"
  "finally"
  "for"
  "function"
  "has"
  "if"
  "import"
  "instanceof"
  "new"
  "or"
  "private"
  "protected"
  "public"
  "return"
  "static"
  "switch"
  "throw"
  "try"
  "using"
  "var"
  "while"
] @keyword

[
  "+"
  "-"
  "*"
  "/"
  "%"
  "="
  "+="
  "-="
  "*="
  "/="
  "%="
  "=="
  "!="
  "<"
  "<="
  ">"
  ">="
  "&&"
  "||"
  "!"
  "&"
  "|"
  "^"
  "~"
  "<<"
  ">>"
  "++"
  "--"
  "=>"
  "?"
] @operator

[
  "."
  ","
  ";"
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "<"
  ">"
] @punctuation.bracket
