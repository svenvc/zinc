initialize-release
readBinaryFrom: stream
	self readHeaderFrom: stream.
	self readEntityWith: ((self entityReaderOn: stream) binary; yourself)