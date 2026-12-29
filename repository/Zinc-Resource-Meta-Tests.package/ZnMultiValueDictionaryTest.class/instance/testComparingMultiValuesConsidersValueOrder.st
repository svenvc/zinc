tests
testComparingMultiValuesConsidersValueOrder
	| one two |
	one := ZnMultiValueDictionary new.
	one at: 'foo' add: 1; at: 'foo' add: 2.
	two := ZnMultiValueDictionary new.
	two at: 'foo' add: 2; at: 'foo' add: 1.
	self deny: one equals: two.
	self deny: two equals: one