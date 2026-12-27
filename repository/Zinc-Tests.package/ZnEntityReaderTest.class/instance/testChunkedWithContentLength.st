testing
testChunkedWithContentLength
	"Transfer-Encoding overrides Content-Length (RFC 9112 section 6.3)"

	| input headers read |
	input := ('3' , String crlf , 'con' , String crlf , '8' , String crlf , 'sequence' , String crlf , '0' , String crlf , String crlf) asByteArray.
	(headers := ZnHeaders new)
		at: 'Transfer-Encoding' put: 'chunked';
		at: 'Content-Length' put: '3'.
	read := [ :bytes | (ZnEntityReader new headers: headers; stream: bytes readStream; yourself) readEntity contents ].
	self assert: (read value: input) equals: 'consequence' asByteArray.
	self should: [ read value: (input first: 8) ] raise: ConnectionClosed