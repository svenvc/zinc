testing
testReadingBufferedPosition
	self withChunkSizesDo: [ :data :chunked |
		#( 1 4 7 100 ) do: [ :bufferSize | | stream reference |
			stream := (ZnBufferedReadStream on: (ZnChunkedReadStream on: chunked readStream)) sizeBuffer: bufferSize; yourself.
			reference := data readStream.
			[ reference atEnd ] whileFalse: [
				self assert: stream position equals: reference position.
				self assert: stream next equals: reference next ].
			self assert: stream position equals: reference position ] ]