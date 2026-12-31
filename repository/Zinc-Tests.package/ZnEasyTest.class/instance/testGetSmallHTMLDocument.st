testing
testGetSmallHTMLDocument
	self
		withServerDo: [ :server |
			| response |
			response := ZnEasy get: server localUrl / #small.
			self assert: response headers contentType equals: ZnMimeType textHtml.
			self assert: response statusLine code equals: 200.
			self assert: (response entity string includesSubstring: 'small') ]