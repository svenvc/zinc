accessing
contentLength
	"Transfer-Encoding overrides Content-Length"

	^ (self isChunked not and: [ self headers includesKey: 'Content-Length' ])
		ifTrue: [ self headers contentLength ]
		ifFalse: [ nil ]