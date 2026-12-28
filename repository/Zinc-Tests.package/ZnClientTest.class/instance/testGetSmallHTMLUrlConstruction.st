testing
testGetSmallHTMLUrlConstruction
	self withServerDo: [ :server |
		| client url |
		url := server localUrl / #small.
		(client := self httpClient)
			http;
			host: url host;
			port: url port;
			path: url pathPrintString;
			get.
		self assert: client isSuccess.
		self assert: client response contentType equals: ZnMimeType textHtml.
		self assert: (client contents includesSubstring: 'Small').
		client close ]