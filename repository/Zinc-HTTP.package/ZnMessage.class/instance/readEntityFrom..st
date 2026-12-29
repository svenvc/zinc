initialize-release
readEntityFrom: stream
	self readEntityWith: (self entityReaderOn: stream)