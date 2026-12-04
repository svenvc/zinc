testing
testContentReader

	| client result |
	self withServerDo: [ :server |
		server onRequestRespond: [ :request | ZnResponse ok: (ZnEntity text: 'BE') ].
		result := (client := ZnClient new)
			          url: server localUrl;
			          contentReader: [ :entity | entity contents reversed ];
			          get.
		self assert: result equals: 'EB'.
		client close ]