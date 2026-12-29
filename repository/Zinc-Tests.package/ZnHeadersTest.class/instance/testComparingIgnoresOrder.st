testing
testComparingIgnoresOrder
	| one two |
	one := ZnHeaders new.
	one at: 'Accept' put: '*/*'; at: 'Host' put: 'foo.com'.
	two := ZnHeaders new.
	two at: 'Host' put: 'foo.com'; at: 'Accept' put: '*/*'.
	self assert: one equals: two.
	self assert: one hash equals: two hash.
	two at: 'Accept' put: 'text/plain'.
	self deny: one equals: two