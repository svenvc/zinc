testing
testProgressNoIfFail
	self withServerDo: [ :server |
		self
			should: [
				self httpClient
					beOneShot;
					signalProgress: true;
					ifFail: [ self fail ];
					get: server localUrl / #small ]
			raise: HTTPProgress ]