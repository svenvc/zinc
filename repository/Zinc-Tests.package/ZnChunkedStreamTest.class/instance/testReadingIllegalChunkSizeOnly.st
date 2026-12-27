testing
testReadingIllegalChunkSizeOnly
	"An illegal size is reported without waiting for what follows"

	self should: [ (ZnChunkedReadStream on: ('zz' , String crlf) readStream) upToEnd ] raise: ZnParseError