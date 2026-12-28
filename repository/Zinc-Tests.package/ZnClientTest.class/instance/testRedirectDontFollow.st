testing
testRedirectDontFollow
	self withServerDo: [ :server | | client target |
		server onRequestRespond: [ :request |
			request uri firstPathSegment = 'one'
				ifTrue: [ ZnResponse redirect: 'two' ]
				ifFalse: [ ZnResponse notFound: request uri ] ].
		target := server localUrl / 'one'.
		(client := self httpClient)
			dontFollowRedirects;
			get: target.
		self assert: client response isRedirect.
		client
			enforceHttpSuccess: true;
			get: target.
		self assert: client response isRedirect.
		client close ]