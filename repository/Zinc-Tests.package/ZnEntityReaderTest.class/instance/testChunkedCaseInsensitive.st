testing
testChunkedCaseInsensitive
	| input reader |
	input := '3' , String crlf , 'con' , String crlf , '0' , String crlf , String crlf.
	(reader := ZnEntityReader new)
		headers: (ZnHeaders new at: 'Transfer-Encoding' put: 'Chunked'; yourself);
		stream: input asByteArray readStream;
		allowReadingUpToEnd.
	self assert: reader readEntity contents equals: 'con' asByteArray