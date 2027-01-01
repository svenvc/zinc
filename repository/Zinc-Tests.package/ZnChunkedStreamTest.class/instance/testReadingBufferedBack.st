testing
testReadingBufferedBack
	"Going back inside the buffer works. Going back further fails, and loses nothing."

	self withChunkSizesDo: [ :data :chunked |
		#( 1 4 7 100 ) do: [ :bufferSize |
			1 to: data size do: [ :count | | stream buffered |
				stream := (ZnBufferedReadStream on: (ZnChunkedReadStream on: chunked readStream)) sizeBuffer: bufferSize; yourself.
				count timesRepeat: [ stream next ].
				buffered := count - 1 \\ bufferSize + 1.
				1 to: buffered do: [ :each |
					self assert: stream back equals: (data at: count - each + 1).
					self assert: stream position equals: count - each ].
				self
					should: [ stream back ]
					raise: Error
					whoseDescriptionIncludes: (count = buffered ifTrue: [ 'Cannot move back from beginning' ] ifFalse: [ 'cannot skip backwards' ])
					description: 'There is nothing to go back to'.
				self assert: stream position equals: count - buffered.
				self assert: stream upToEnd equals: (data allButFirst: count - buffered) ] ] ]