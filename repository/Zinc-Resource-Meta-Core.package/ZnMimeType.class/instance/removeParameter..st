parameters
removeParameter: key

	parameters ifNil: [ ^ self ].
	^ self parameters removeKey: key asLowercase ifAbsent: [ nil ]