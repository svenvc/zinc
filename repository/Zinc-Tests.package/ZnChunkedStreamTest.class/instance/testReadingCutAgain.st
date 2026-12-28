testing
testReadingCutAgain
	| stream |
	stream := ZnChunkedReadStream on: ('10' , String crlf , 'only five') readStream.
	2 timesRepeat: [ self should: [ stream atEnd ] raise: ConnectionClosed ]