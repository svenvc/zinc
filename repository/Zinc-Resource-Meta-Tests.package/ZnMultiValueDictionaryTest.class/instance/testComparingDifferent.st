tests
testComparingDifferent
	| one two |
	one := ZnMultiValueDictionary new.
	one at: 'foo' put: 1; at: 'bar' put: 2.
	self deny: one equals: ZnMultiValueDictionary new.
	self deny: one equals: nil.
	"different value"
	two := ZnMultiValueDictionary new.
	two at: 'foo' put: 1; at: 'bar' put: 3.
	self deny: one equals: two.
	self deny: two equals: one.
	"different key, also when its value is nil"
	two := ZnMultiValueDictionary new.
	two at: 'foo' put: 1; at: 'baz' put: nil.
	self deny: one equals: two.
	self deny: two equals: one.
	"missing key"
	two := ZnMultiValueDictionary new.
	two at: 'foo' put: 1.
	self deny: one equals: two.
	self deny: two equals: one