testing
testIllegalContentLength
	self withServerDo: [ :server |
		| client |
		self deny: server debugMode.
		client := ZnClient new
			url: server localUrl / #echo;
			yourself.
		"Force a content-length header that is not a number"
		client headerAt: 'Content-Length' put: 'abc'.
		client get.
		self assert: client response code equals: 400.
		self assert: (client response entity contents includesSubstring: 'ZnParseError').
		client close ]