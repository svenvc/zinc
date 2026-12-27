testing
testReadingCut
	| chunked lastChunkEnd |
	chunked := '5;a=b' , String crlf , 'hello' , String crlf , '0A' , String crlf , '0123456789' , String crlf , '0' , String crlf.
	lastChunkEnd := chunked size.
	chunked := chunked , 'X-Check: abc' , String crlf , String crlf.
	0 to: lastChunkEnd do: [ :size |
		{ chunked. chunked asByteArray } do: [ :each |
			self
				should: [ (ZnChunkedReadStream on: (each first: size) readStream) upToEnd ]
				raise: ConnectionClosed ] ].
	self assert: (ZnChunkedReadStream on: chunked readStream) upToEnd equals: 'hello0123456789'