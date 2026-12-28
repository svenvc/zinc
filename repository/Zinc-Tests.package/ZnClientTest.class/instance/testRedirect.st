testing
testRedirect
	self withServerDo: [ :server | | client response target |
		server onRequestRespond: [ :request |
			request uri firstPathSegment = 'one'
				ifTrue: [ ZnResponse redirect: 'two' ]
				ifFalse: [
					request uri firstPathSegment = 'two'
						ifTrue: [ ZnResponse ok: (ZnEntity text: 'OK!') ]
						ifFalse: [ ZnResponse notFound: request uri ] ] ].
		target := server localUrl / 'one'.
		client := self httpClient url: target.
		client get.
		self assert: client isSuccess.
		self assert: client contents equals: 'OK!'.
		client
			close;
			maxNumberOfRedirects: 0;
			url: target.
		self should: [ client get ] raise: ZnTooManyRedirects.
		client close.
		response := [
			self httpClient
				beOneShot;
				maxNumberOfRedirects: 0;
				get: target;
				response ] on: ZnTooManyRedirects do: [ :exception | exception resume: #doNotRetry ].
		self assert: response isRedirect ]