private
getNextChunkSize
	| line size |
	line := (ZnLineReader on: stream) nextLine.
	size := line isEmpty
		ifTrue: [ 0 ]
		ifFalse: [
			[ Integer readFrom: (line copyUpTo: $;) base: 16 ]
				on: Error
				do: [ ZnParseError signal: 'Illegal HTTP chunk size' ] ].
	"Chunk data, extra headers or an empty line must follow"
	stream peek ifNil: [ self signalIncomplete ].
	^ size