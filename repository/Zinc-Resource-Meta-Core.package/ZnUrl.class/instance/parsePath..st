parsing
parsePath: stream
	stream peekFor: $/.
	[ stream atEnd ] whileFalse: [ | rawSegment segment |
		rawSegment := String streamContents: [ :stringStream |
			[ stream atEnd not and: [ stream peek ~= $/ ] ] whileTrue: [
				stringStream nextPut: stream next ] ].
		segment := self decodePercent: rawSegment.
		segment = '.'
			ifFalse: [
				segment = '..'
					ifTrue: [ self removeLastPathSegment ]
					ifFalse: [ self addPathSegment: segment ] ].
		((stream peekFor: $/) and: [ stream atEnd ])
			ifTrue: [ self closePath ] ]