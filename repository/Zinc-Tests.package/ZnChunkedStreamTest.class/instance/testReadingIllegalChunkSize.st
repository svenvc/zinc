testing
testReadingIllegalChunkSize
	| chunked |
	chunked := 'zz' , String crlf , 'abc' , String crlf , '0' , String crlf , String crlf.
	self should: [ (ZnChunkedReadStream on: chunked readStream) upToEnd ] raise: ZnParseError