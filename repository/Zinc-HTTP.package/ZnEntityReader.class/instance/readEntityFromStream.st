private
readEntityFromStream
	| entity decodedEntityLength chunkedStream limitedStream isChunked |
	chunkedStream := (isChunked := self isChunked) ifTrue: [ stream := ZnChunkedReadStream on: stream ] ifFalse: [ nil ].
	self isGzipped
		ifTrue: [
			self hasContentLength
				ifTrue: [ stream := limitedStream := ZnLimitedReadStream on: stream limit: self contentLength ]
				ifFalse: [
					"InflateStream asks its source for its position, which a socket stream cannot answer"
					isChunked ifFalse: [ stream := ZnLimitedReadStream on: stream limit: SmallInteger maxVal ] ].
			decodedEntityLength := nil.
			stream := GZipReadStream on: stream ]
		ifFalse: [ decodedEntityLength := self contentLength ].
	entity := self readFrom: stream usingType: self contentType andLength: decodedEntityLength.
	self isStreaming ifTrue: [
		decodedEntityLength ifNotNil: [ limitedStream := entity stream ].
		entity transferStream: (chunkedStream ifNil: [ limitedStream ]) ].
	isChunked ifTrue: [
		self isIdentityEncoded ifTrue: [ entity contentLength: stream totalSize ].
		chunkedStream extraHeaders ifNotNil: [ :extraHeaders | self headers addAll: extraHeaders ] ].
	^ entity