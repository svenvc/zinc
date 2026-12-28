private
withGivenUpRequestDo: block
	"Evaluate block with a client that holds an open connection, the url of a request for it to give up,
	a semaphore signalled when that request reached the server, and one to signal for the server to answer it.
	Assert that the requests that follow get their own answers, over one connection."

	self withServerDo: [ :server | | client arrived answer connection |
		arrived := Semaphore new.
		answer := Semaphore new.
		server onRequestRespond: [ :request |
			request uri lastPathSegment = 'slow' ifTrue: [ arrived signal. answer wait ].
			ZnResponse ok: (ZnEntity text: request uri lastPathSegment) ].
		client := ZnClient new.
		[ self assert: (client get: server localUrl / 'first') equals: 'first'.
			block value: client value: server localUrl / 'slow' value: arrived value: answer.
			answer signal.
			self assert: (client get: server localUrl / 'second') equals: 'second'.
			connection := client connection.
			self assert: (client get: server localUrl / 'third') equals: 'third'.
			self assert: client connection identicalTo: connection
		] ensure: [ client close ] ]