testing
testGzippedChunkedCut
	"GZipReadStream reads 65536 bytes at a time, and finishes without the last byte of this body"

	| data input headers read |
	data := ByteArray new: 65514.
	input := '10001' , String crlf
		, (#[ 31 139 8 0 0 0 0 0 0 255 1 234 255 21 0 ] , data , #[ 134 221 82 177 234 255 0 0 ]) asString
		, String crlf.
	(headers := ZnHeaders new)
		at: 'Transfer-Encoding' put: 'chunked';
		at: 'Content-Encoding' put: 'gzip'.
	read := [ :string |
		(ZnEntityReader new headers: headers; stream: string asByteArray readStream; streaming; yourself) readEntity stream upToEnd ].
	self assert: (read value: input , '0' , String crlf , String crlf) equals: data.
	self should: [ read value: input ] raise: ConnectionClosed