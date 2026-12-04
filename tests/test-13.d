print "=== Testing functions ==="

// Function as literal
var add := func(a, b) => a + b
print add(2, 3)  // 5

// Function with body
var factorial := func(n) is
    if n <= 1 then
        return 1
    else
        return n * factorial(n - 1)
    end
end

print factorial(5)  // 120

// Function as parameter
var apply := func(f, x) => f(x)
var double := func(x) => x * 2
print apply(double, 5)  // 10

// Function returning function
var makeAdder := func(n) is
    return func(x) => x + n
end

var add5 := makeAdder(5)
print add5(10)  // 15

// Multiple parameters
var sum := func(a, b, c) => a + b + c
print sum(1, 2, 3)  // 6

// Function with no parameters
var hello := func() => "Hello, World!"
print hello()  // Hello, World!

// Named and positional tuple fields can be passed as a single argument.
var getAnswer := func(pair) => pair.2
var decorateName := func(pair) => pair.name + "!"
print getAnswer({name := "answer", 42})  // 42
print decorateName({name := "answer", 42})  // answer!

// A function can return a tuple for subsequent member access.
var makePoint := func(x, y) => {x := x, y := y}
print makePoint(3, 4).y  // 4

// Lambdas accept typed parameters and support zero parameters.
var typedAdd := (x: int, y: int) => x + y
var answer := () => 42
print typedAdd(2, 3)  // 5
print answer()  // 42

// Typed function parameters and return values.
func repeat(value: string, count: int): string is
    var result := ""
    var i := 0
    while i < count loop
        result := result + value
        i := i + 1
    end
    return result
end
print repeat("ab", 3)  // ababab
