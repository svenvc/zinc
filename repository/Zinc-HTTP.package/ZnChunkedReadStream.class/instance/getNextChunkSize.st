private
getNextChunkSize
	| line |
	line := (ZnLineReader on: stream) nextLine.
	"Chunk data, extra headers or an empty line must follow"
	stream peek ifNil: [ self signalIncomplete ].
	line isEmpty ifTrue: [ ^ 0 ].
	^ [ Integer readFrom: (line copyUpTo: $;) base: 16 ]
		on: Error
		do: [ ZnParseError signal: 'Illegal HTTP chunk size' ]