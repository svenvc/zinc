testing
testSymbolKeys
	| headers |
	headers := ZnHeaders new.
	headers at: #'Content-Type' put: 'text/plain'; at: #Etag put: '"1"'.
	headers keysAndValuesDo: [ :key :value | self deny: key isSymbol ].
	self assert: (headers at: #'Content-Type') equals: 'text/plain'.
	self assert: (headers includesKey: #Etag)