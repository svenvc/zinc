accessing
back
	"Move backwards one element and return it"

	position > 1 ifTrue: [
		position := position - 1.
		^ buffer at: position ].
	self position = 0 ifTrue: [ self error: 'Cannot move back from beginning' ].
	self position: self position - 1.
	"My buffer is empty now. Filling it could change what the positions of a compressed stream mean."
	^ stream peek