testing
testReadingPosition
	self withChunkSizesDo: [ :data :chunked | | stream reference |
		stream := ZnChunkedReadStream on: chunked readStream.
		reference := data readStream.
		[ reference atEnd ] whileFalse: [
			self assert: stream position equals: reference position.
			self assert: stream next equals: reference next ].
		self assert: stream position equals: reference position ]