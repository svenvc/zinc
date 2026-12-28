testing
testGetSmallHTMLStreaming
	self withServerDo: [ :server |
		| client result contents |
		result := (client := self httpClient)
			url: server localUrl / #small;
			streaming: true;
			get.
		self assert: client isSuccess.
		self assert: client response contentType equals: ZnMimeType textHtml.
		self assert: result isStream.
		self assert: client entity stream equals: result.
		contents := ZnUTF8Encoder new decodeBytes: result upToEnd.
		self assert: (contents includesSubstring: 'Small').
		client close ]