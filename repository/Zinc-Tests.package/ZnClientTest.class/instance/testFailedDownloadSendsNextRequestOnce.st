testing
testFailedDownloadSendsNextRequestOnce
	self withStreamingServerDo: [ :client :server :paths |
		self deny: (client url: server localUrl / 'missing'; downloadTo: 'never-written').
		client streaming: false; url: server localUrl / 'order'; entity: (ZnEntity text: 'one book'); post.
		self assert: client isSuccess.
		self assert: paths asArray equals: #('missing' 'order') ]