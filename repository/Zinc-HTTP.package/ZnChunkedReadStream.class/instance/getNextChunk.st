private
getNextChunk
	| size |
	(size := self getNextChunkSize) = 0
		ifTrue: [
			atEnd := true.
			chunk := position := limit := nil.
			self getExtraHeaders ]
		ifFalse: [
			totalSize := totalSize + size.
			chunkCount := chunkCount + 1.
			self ensureChunkBufferOfSize: size.
			position := limit := 0.
			(stream next: size into: chunk) size < size ifTrue: [ self signalIncomplete ].
			(stream next: 2) size < 2 ifTrue: [ self signalIncomplete ]. "consume CRLF"
			limit := size ]