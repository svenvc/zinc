testing
testReadingUpToEndAfterPartialRead
	self withChunkSizesDo: [ :data :chunked |
		0 to: data size do: [ :count | | stream |
			stream := ZnChunkedReadStream on: chunked readStream.
			self assert: (stream next: count) equals: (data first: count).
			self assert: stream upToEnd equals: (data allButFirst: count).
			self assert: stream position equals: data size.
			stream := ZnChunkedReadStream on: chunked readStream.
			stream position: count.
			self assert: stream contents equals: (data allButFirst: count) ] ]