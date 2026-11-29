testing
testReadingPortOutOfRange
	| string |
	string := 'GET http://foo:65536/bar HTTP/1.1', String crlf.
	self should: [ ZnRequestLine readFrom: string readStream ] raise: ZnPortNotANumber