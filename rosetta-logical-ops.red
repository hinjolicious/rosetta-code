Red [ "Logical Operations - Hinjo, 23 July 2025" ]

test: func [a b] [
	foreach op [and or xor not] [
		either op = 'not 
			[ print [op a "==>" do compose [(op) a]] ]
			[ print [a op b "==>" do compose [a (op) b]] ]
	] print ""
]

test true true
test true false
test false true
test false false

comment {
true and true ==> true
true or true ==> true
true xor true ==> false
not true ==> false

true and false ==> false
true or false ==> true
true xor false ==> true
not true ==> false

false and true ==> false
false or true ==> true
false xor true ==> true
not false ==> true

false and false ==> false
false or false ==> false
false xor false ==> false
not false ==> true
}