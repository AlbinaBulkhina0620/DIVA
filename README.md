# DIVA - Dynamic Interpreted Versatile Application

**DIVA** is a dynamically typed language implemented in *Java*. It uses *tree-walking interpreter* to execute programs from an abstract syntax tree (AST).

The implementation includes *a lexer, parser, semantic analyzer, AST optimizer, and interpreter.*

## Language Features
### Core features
| Category | Features |
|---|---|
| **Dynamic Typing** | Variables can hold values of different types, with types determined dynamically and optional type annotations supported |
| **Primitive Types** | Integer (`int`), real (`real`), boolean (`bool`), string (`string`), and `none` values. |
| **Composite Types** | Arrays, tuples, and functions as first-class values. |
| **Variables and Scope** | Variable declarations, assignment, optional type annotations, nested scopes, and variable shadowing. |
| **Operators** | Arithmetic, comparison, and logical operators, including `and`, `or`, `xor`, and `not`. |
| **Control Flow** | Conditional statements (`if`/`else`), `while` loops, `for` loops, unconditional `loop` statements, and `exit`. |
| **Functions** | Named and anonymous functions, parameters, return values, recursion, and closures. |
| **Arrays** | Array creation, element access and modification, concatenation, nested arrays, and the `length` property. |
| **Tuples** | Ordered collections with positional or named fields, nested tuples, and tuple concatenation. |
| **Type Checking** | Type testing using the `is` operator, alongside semantic and runtime validation. |


### Additional features
- **Lambda expressions** — concise anonymous functions using the `=>` syntax.
- **Compound assignment** — operators such as `+=` and `-=`.
- **Increment and decrement** — `++` and `--` operators.
- **Range expressions** — integer ranges using `..`, including ascending and descending iteration.
- **Pipe operator (`|>`)** — passes the result of an expression as an argument to a function, making function calls easier to read and compose.
- **Short-circuit evaluation** — logical `and` and `or` evaluate their right operand only when necessary.
- **1-based indexing** — array and tuple indexing starts at `1` rather than `0`.
- **AST optimization** — simplifies expressions and removes unnecessary computations before program execution.
- **Error reporting** — lexical, syntax, semantic, and runtime error detection with informative diagnostic messages.


## Getting Started

### Requirements

- Java Development Kit (JDK) 17 or later
- No external dependencies or build tools required

### Running DIVA

To compile and execute a DIVA program:

**Linux / macOS:**
```bash
bash scripts/run.sh tests/test-13.d
```

**Windows (PowerShell):**
```powershell
.\scripts\run.ps1 tests/test-13.d
```

To display the AST before and after optimization, use the `--ast` option:

```bash
bash scripts/run.sh --ast tests/test-13.d
```

To display the full execution pipeline for a `.d` program, use `--trace`:

**Linux / macOS:**
```bash
bash scripts/run.sh --trace tests/test-13.d
```

**Windows (PowerShell):**
```powershell
.\scripts\run.ps1 tests/test-13.d -Trace
```

Trace mode prints the source, lexer tokens (type, lexeme/value, and source position), parser AST, semantic-analysis result, optimized AST, and then the interpreter output. It stops at the first failing stage and prints that stage's diagnostics. It is a diagnostic run, not an automated assertion-based test.

### Running Tests

Run the automated test suites using:

**Linux / macOS:**
```bash
bash scripts/test.sh
```

**Windows (PowerShell):**
```powershell
.\scripts\test.ps1
```


## Syntax Examples

The following examples demonstrate the main features of DIVA. Additional examples can be found in the `tests/` directory.

### Variables and Dynamic Typing

Variables are declared using `var` and initialized with `:=`. Their types can change during execution.

```text
var x := 42
x := 3.14
x := "Hello, DIVA!"

print x  // Hello, DIVA!
```

### Conditions and Loops

DIVA supports conditional statements, `while` loops, `for` loops, and `loop` statements with `exit`.

```text
var x := 5

if x > 0 then
    print "Positive"
else
    print "Non-positive"
end

for i in 1..5 loop
    print i * i
end
```

### Arrays and Tuples

Arrays are mutable and use 1-based indexing. Tuples support both named and positional access.

```text
var numbers := [10, 20, 30]
numbers[2] := 99
print numbers  // [10, 99, 30]

var person := {name := "Alice", age := 21}
print person.name  // Alice
print person.2     // 21
```

### Functions and Recursion

Functions are first-class values and support recursion.

```text
var factorial := func(n) is
    if n <= 1 then
        return 1
    else
        return n * factorial(n - 1)
    end
end

print factorial(5)  // 120
```

### Lambda Functions and Closures

Functions can be passed as arguments and returned from other functions. Closures retain access to variables from their defining scope.

```text
var double := func(x) => x * 2
print double(5)  // 10

var makeAdder := func(n) is
    return func(x) => x + n
end

var add5 := makeAdder(5)
print add5(10)  // 15
```

## Architecture

DIVA is implemented in Java as a tree-walking interpreter. The source code passes through five main stages:

1. **Lexical Analysis** — converts source code into tokens.
2. **Parsing** — builds an Abstract Syntax Tree (AST).
3. **Semantic Analysis** — validates the program's semantics.
4. **Optimization** — simplifies the AST before execution.
5. **Interpretation** — traverses the AST and executes the program.

### Project Structure

```text
DIVA/
├── src/
│   ├── Main.java
│   ├── ast/
│   │   ├── Expr.java
│   │   └── Stmt.java
│   ├── lexer/
│   │   ├── Lexer.java
│   │   ├── Token.java
│   │   └── TokenType.java
│   ├── parser/
│   │   ├── Parser.java
│   │   └── ParseError.java
│   ├── semantic/
│   │   ├── SemanticAnalyzer.java
│   │   └── Optimizer.java
│   └── runtime/
│       ├── Interpreter.java
│       ├── Environment.java
│       ├── UserFunction.java
│       └── RuntimeError.java
├── tests/
│   ├── InterpreterTest.java
│   ├── SemanticTests.java
│   ├── EnvironmentTest.java
│   ├── RuntimeErrorTest.java
│   ├── test-1.d ... test-15.d
│   └── semantic/
│       ├── demo.d
│       └── errors.d
├── scripts/
│   ├── run.sh
│   ├── run.ps1
│   ├── test.sh
│   └── test.ps1
├── .gitignore
└── README.md
```

## Testing
DIVA includes *automated Java tests and 15 sample .d programs* to verify language features and interpreter behavior.

The test suites cover:

- **Interpreter** - expressions, control flow, functions, arrays, tuples, and runtime behavior.

- **Semantic Analysis and Optimization** - scope rules, type validation, error detection, and AST transformations.

- **Runtime Environment** - variable bindings, nested scopes, and closures.

- **Error Handling** - runtime exceptions and diagnostic messages.


