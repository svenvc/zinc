testing
testParsingPortOutOfRange
	self should: [ ZnUrl fromString: 'http://foo:0' ] raise: ZnPortNotANumber.
	self should: [ ZnUrl fromString: 'http://foo:65536' ] raise: ZnPortNotANumber