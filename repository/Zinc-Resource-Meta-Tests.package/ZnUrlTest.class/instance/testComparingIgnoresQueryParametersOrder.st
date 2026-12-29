testing
testComparingIgnoresQueryParametersOrder
	| one two |
	one := 'http://foo.com/api/do?limit=10&start=1' asZnUrl.
	two := 'http://foo.com/api/do?start=1&limit=10' asZnUrl.
	self assert: one equals: two.
	self assert: two equals: one.
	self assert: one hash equals: two hash.
	"comparing does not change how each one is printed"
	self assert: one printString equals: 'http://foo.com/api/do?limit=10&start=1'.
	self assert: two printString equals: 'http://foo.com/api/do?start=1&limit=10'