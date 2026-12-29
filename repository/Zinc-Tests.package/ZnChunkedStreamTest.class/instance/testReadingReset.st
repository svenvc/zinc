testing
testReadingReset
	self withChunkSizesDo: [ :data :chunked | | stream |
		stream := ZnChunkedReadStream on: chunked readStream.
		stream reset.
		self assert: stream next equals: data first.
		self
			should: [ stream reset ]
			raise: Error
			whoseDescriptionIncludes: 'cannot skip backwards'
			description: 'Chunks that were read are not kept'.
		self assert: stream upToEnd equals: data allButFirst ]