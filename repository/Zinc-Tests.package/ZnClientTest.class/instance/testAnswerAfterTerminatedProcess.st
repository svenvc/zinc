testing
testAnswerAfterTerminatedProcess
	self withGivenUpRequestDo: [ :client :url :arrived :answer | | process |
		process := [ client get: url ] fork.
		arrived wait.
		process terminate ]