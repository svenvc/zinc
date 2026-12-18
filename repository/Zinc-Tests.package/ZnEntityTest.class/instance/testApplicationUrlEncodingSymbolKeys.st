testing
testApplicationUrlEncodingSymbolKeys
	| entity |
	entity := ZnApplicationFormUrlEncodedEntity new.
	entity at: #username put: 'john'; at: #password add: 'secret'.
	entity fieldsDo: [ :key :value | self deny: key isSymbol ].
	self assert: (entity at: #username) equals: 'john'.
	self assert: (entity includesField: #password)