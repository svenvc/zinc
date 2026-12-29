testing
testReadingBufferedReset
	"A reset fails once something was read, and loses nothing."

	self withChunkSizesDo: [ :data :chunked |
		#( 1 4 7 100 ) do: [ :bufferSize |
			0 to: data size do: [ :count | | stream |
				stream := (ZnBufferedReadStream on: (ZnChunkedReadStream on: chunked readStream)) sizeBuffer: bufferSize; yourself.
				count timesRepeat: [ stream next ].
				count = 0
					ifTrue: [ stream reset ]
					ifFalse: [
						self
							should: [ stream reset ]
							raise: Error
							whoseDescriptionIncludes: 'cannot skip backwards'
							description: 'Chunks that were read are not kept' ].
				self assert: stream position equals: count.
				self assert: stream upToEnd equals: (data allButFirst: count) ] ] ]