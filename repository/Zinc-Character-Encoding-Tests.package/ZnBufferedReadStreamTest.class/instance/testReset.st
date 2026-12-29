tests
testReset
	"A reset reads again from the stream under it, not from the buffer"

	| source stream |
	source := (1 to: 20) asByteArray.
	stream := ZnBufferedReadStream on: source readStream.
	self assert: (stream next: 3) equals: #[ 1 2 3 ].
	source at: 1 put: 100.
	stream reset.
	self assert: stream position equals: 0.
	self assert: stream upToEnd equals: source