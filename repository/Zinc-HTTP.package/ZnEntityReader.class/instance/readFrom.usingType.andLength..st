private
readFrom: readStream usingType: contentType andLength: length
	| entityClass selector source |
	source := (self isChunked and: [ self isGzipped ])
		ifTrue: [ ZnGZipReadStream newFrom: readStream ]
		ifFalse: [ readStream ].
	entityClass := self isStreaming
		ifTrue: [ ZnStreamingEntity ]
		ifFalse: [ ZnEntity ].
	selector := self isBinary
		ifTrue: [ #readBinaryFrom:usingType:andLength: ]
		ifFalse: [ #readFrom:usingType:andLength: ].
	^ entityClass perform: selector
		with: source
		with: contentType
		with: length