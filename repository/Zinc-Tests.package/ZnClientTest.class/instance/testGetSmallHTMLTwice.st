testing
testGetSmallHTMLTwice
	self withServerDo: [ :server |
		| client url |
		url := server localUrl / #small.
		(client := self httpClient)
			url: url;
			get.
		self assert: client isSuccess.
		self assert: client response contentType equals: ZnMimeType textHtml.
		self assert: (client contents includesSubstring: 'Small').
		client
			url: url pathPrintString;
			get.
		self assert: client isSuccess.
		self assert: client response contentType equals: ZnMimeType textHtml.
		self assert: (client contents includesSubstring: 'Small').
		client close ]