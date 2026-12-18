accessing
at: key ifAbsent: block
	^ self fields at: key asString ifAbsent: block