initialize-release
readStreamingFrom: stream
	self readHeaderFrom: stream.
	self readEntityWith: ((self entityReaderOn: stream) streaming; yourself)