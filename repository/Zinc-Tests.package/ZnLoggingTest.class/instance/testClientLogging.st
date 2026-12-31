tests
testClientLogging

	| client count |
	ZnServer withOSAssignedPortDo: [ :server |
		server logLevel: 0.
		logEventCollection removeAll.
		(client := ZnClient new)
			clientId: #C1;
			beOneShot.
		client get: server localUrl / #small.
		client close ].
	count := ZnLogEvent announcer numberOfSubscriptions.
	ZnLogEvent announcer unsubscribe: self.
	self
		assert: ZnLogEvent announcer numberOfSubscriptions
		equals: count - 1.
	self deny: logEventCollection isEmpty.
	self assert: logEventCollection anyOne clientId equals: #C1