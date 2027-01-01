parameters
parameterAt: key ifAbsent: block

	parameters ifNil: [ ^ block value ].
	^ self parameters at: key asLowercase ifAbsent: block