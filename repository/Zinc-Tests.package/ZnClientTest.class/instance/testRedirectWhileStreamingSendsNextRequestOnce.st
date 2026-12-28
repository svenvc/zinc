testing
testRedirectWhileStreamingSendsNextRequestOnce
	self withStreamingServerDo: [ :client :server :paths |
		client streaming: true; get: server localUrl / 'redirect'.
		self assert: client isSuccess.
		self assert: client contents upToEnd size equals: 100000.
		self assert: paths asArray equals: #('redirect' 'plain') ]