accessing
position: anInteger
	| bufferEnd bufferStart |
	bufferEnd := stream position.
	bufferStart := bufferEnd - limit.
	(anInteger between: bufferStart and: bufferEnd)
		ifTrue: [ position := anInteger - bufferStart + 1 ]
		ifFalse: [
			"We update the position in the underlying stream and, unless that failed, reset the buffer"
			stream position: anInteger.
			self discardBuffer ]