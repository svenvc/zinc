testing
testAnswerAfterReturnFromProgress
	self withGivenUpRequestDo: [ :client :url :arrived :answer |
		client signalProgress: true.
		[ client get: url ] on: HTTPProgress do: [ :progress |
			(progress messageText beginsWith: 'Reading') ifFalse: [ progress resume ] ] ]