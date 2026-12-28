testing
testAnswerAfterTimeout
	self withGivenUpRequestDo: [ :client :url :arrived :answer |
		[ client get: url ] valueWithin: (Duration milliSeconds: 100) onTimeout: [ ] ]