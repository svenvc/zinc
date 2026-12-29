tests
testBackInBuffer
	| source |
	source := (1 to: 20) asByteArray.
	#( 4 7 100 ) do: [ :bufferSize |
		1 to: source size do: [ :count | | stream |
			stream := (ZnBufferedReadStream on: source readStream) sizeBuffer: bufferSize; yourself.
			count timesRepeat: [ stream next ].
			count to: 1 by: -1 do: [ :each |
				self assert: stream back equals: (source at: each).
				self assert: stream position equals: each - 1 ].
			self
				should: [ stream back ]
				raise: Error
				whoseDescriptionIncludes: 'Cannot move back from beginning'
				description: 'There is nothing to go back to'.
			self assert: stream upToEnd equals: source ] ]