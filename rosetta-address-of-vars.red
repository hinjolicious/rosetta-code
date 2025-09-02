Red/System []

print ["pointer test:" newline]

a: 100
print ["a is an integer variable, value: " a newline]

p: declare pointer! [integer!]
p: :a
print ["p is the address of a: " p newline]
print ["p/value refer to the value pointed to by p: " p/value newline]

q: declare pointer! [integer!]
q: p + 1
print ["q is p + 1: " q " q/value is (uninitialized): " q/value newline]

print ["q - p: " (q - p) newline]

comment { ;=== OUTPUT ===
pointer test:
a is an integer variable, value: 100
p is the address of a: 004030A8
p/value refer to the value pointed to by p: 100
q is p + 1: 004030AC q/value is (uninitialized): 1936269409
q - p: 00000004
}