testing
testHttpBin
	| client |
	self ensureSocketStreamFactory.
	self isNativeSSLPluginPresent ifFalse: [ ^ self ]. 
	(client := self httpClient) 
		https; host: self httpBin; get: 'anything'.
	self assert: client isSuccess.
	self assert: (client contents includesSubstring: 'anything').
	client close