testing
testAnswerInTimeoutBlock
	"The block runs before the request that timed out is unwound"

	self withGivenUpRequestDo: [ :client :url :arrived :answer | | instead |
		instead := [ client get: url ]
			valueWithin: (Duration milliSeconds: 100)
			onTimeout: [
				answer signal.
				client get: url / 'instead' ].
		self assert: instead equals: 'instead' ]