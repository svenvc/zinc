testing
testGetSmallHTMLOneShot
	self withServerDo: [ :server |
		| client |
		(client := self httpClient)
			beOneShot;
			url: server localUrl / #small;
			get.
		self assert: client isSuccess.
		self assert: client response contentType equals: ZnMimeType textHtml.
		self assert: (client contents includesSubstring: 'Small').
		self deny: client isConnected ]