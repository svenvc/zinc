accessing
parameters: aDictionary
	aDictionary ifNil: [ parameters := nil. ^ self ].
	parameters := SmallDictionary new.
	aDictionary keysAndValuesDo: [ :key :value |
		parameters at: key asLowercase put: value ]