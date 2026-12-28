testing
testIfModifiedSinceNotModified
	self withServerDo: [ :server |
		| client response |
		server onRequestRespond: [ :request |
			(request headers includesKey: 'If-Modified-Since')
				ifTrue: [ ZnResponse notModified ]
				ifFalse: [ ZnResponse ok: (ZnEntity html: '<html><body>Small</body></html>') ] ].
		(client := self httpClient)
			host: server localUrl host;
			port: server localUrl port.
		[
			response := client
				url: '/small.html';
				setIfModifiedSince: (Date year: 2012 month: 9 day: 1);
				get;
				response.
			self assert: response isNotModified.
			self assert: response hasEntity not ] ensure: [ client close ] ]