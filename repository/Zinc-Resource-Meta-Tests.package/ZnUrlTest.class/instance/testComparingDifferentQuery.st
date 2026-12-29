testing
testComparingDifferentQuery
	| url |
	url := 'http://foo.com/?a=1&b=2' asZnUrl.
	#('http://foo.com/' 'http://foo.com/?a=1' 'http://foo.com/?a=1&b=3' 'http://foo.com/?a=2&b=1' 'http://foo.com/?a=1&c=2' 'http://foo.com/?a=1&b' 'http://foo.com/?a=1&b=2&c=3')
		do: [ :each |
			self deny: url equals: each asZnUrl.
			self deny: each asZnUrl equals: url ].
	"the order of the values of a repeated parameter is significant"
	self assert: 'http://foo.com/?a=1&b=3&a=2' asZnUrl equals: 'http://foo.com/?b=3&a=1&a=2' asZnUrl.
	self deny: 'http://foo.com/?a=1&a=2' asZnUrl equals: 'http://foo.com/?a=2&a=1' asZnUrl