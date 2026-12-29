testing
testReadingBufferedReset
	"A reset works while the start is in the buffer. After that it fails, and loses nothing."

	self withChunkSizesDo: [ :data :chunked |
		#( 1 4 7 100 ) do: [ :bufferSize |
			0 to: data size do: [ :count | | stream |
				stream := (ZnBufferedReadStream on: (ZnChunkedReadStream on: chunked readStream)) sizeBuffer: bufferSize; yourself.
				count timesRepeat: [ stream next ].
				count <= bufferSize
					ifTrue: [
						stream reset.
						self assert: stream position equals: 0.
						self assert: stream upToEnd equals: data ]
					ifFalse: [
						self
							should: [ stream reset ]
							raise: Error
							whoseDescriptionIncludes: 'cannot skip backwards'
							description: 'The start is no longer in the buffer'.
						self assert: stream position equals: count.
						self assert: stream upToEnd equals: (data allButFirst: count) ] ] ] ]