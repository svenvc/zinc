tests
testComparingIgnoresKeyOrder
	| one two |
	one := ZnMultiValueDictionary new.
	one at: 'foo' add: 1; at: 'bar' add: 2; at: 'foo' add: 3.
	two := ZnMultiValueDictionary new.
	two at: 'bar' add: 2; at: 'foo' add: 1; at: 'foo' add: 3.
	self assert: one equals: one.
	self assert: one equals: two.
	self assert: two equals: one.
	self assert: one hash equals: two hash