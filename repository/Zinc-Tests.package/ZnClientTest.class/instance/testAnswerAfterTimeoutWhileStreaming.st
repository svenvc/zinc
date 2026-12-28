testing
testAnswerAfterTimeoutWhileStreaming
	self withGivenUpRequestDo: [ :client :url :arrived :answer |
		client streaming: true.
		[ client get: url ] valueWithin: (Duration milliSeconds: 100) onTimeout: [ ].
		client streaming: false ]