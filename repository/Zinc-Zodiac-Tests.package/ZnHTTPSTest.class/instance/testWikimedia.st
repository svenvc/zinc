testing
testWikimedia
	| client |
	self ensureSocketStreamFactory.
	self isNativeSSLPluginPresent ifFalse: [ ^ self ]. 
	(client := self httpClient) 
		https; 
		host: self wikimedia; 
		get.
	self assert: client isSuccess.
	self assert: (client contents includesSubstring: 'Wikimedia').
	client close