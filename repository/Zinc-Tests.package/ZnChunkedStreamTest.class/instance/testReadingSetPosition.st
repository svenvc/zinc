testing
testReadingSetPosition
	self withChunkSizesDo: [ :data :chunked | | stream |
		stream := ZnChunkedReadStream on: chunked readStream.
		stream position: 6.
		self assert: stream next equals: (data at: 7).
		self
			should: [ stream position: 6 ]
			raise: Error
			whoseDescriptionIncludes: 'cannot skip backwards'
			description: 'Chunks that were read are not kept'.
		self assert: stream next equals: (data at: 8) ]