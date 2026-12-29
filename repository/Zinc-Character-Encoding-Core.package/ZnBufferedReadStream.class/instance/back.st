accessing
back
	"Move backwards one element and return it"

	| targetPosition |
	position > 1 ifTrue: [
		position := position - 1.
		^ buffer at: position ].
	self position = 0 ifTrue: [ self error: 'Cannot move back from beginning' ].
	targetPosition := self position - 1.
	"Assume that the caller may want to go back a few elements before reading forward again"
	self position: (targetPosition - 10 max: 0).
	self nextBuffer.
	self position: targetPosition.
	^ self peek