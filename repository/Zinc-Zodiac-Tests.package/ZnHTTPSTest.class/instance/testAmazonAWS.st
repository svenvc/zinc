testing
testAmazonAWS
	| client |
	self ensureSocketStreamFactory.
	self isNativeSSLPluginPresent ifFalse: [ ^ self ].
	(client := self httpClient) 
		https; 
		host: self awsAmazon; 
		get.
	self assert: client isSuccess.
	self assert: (client contents includesSubstring: 'Amazon').
	client close