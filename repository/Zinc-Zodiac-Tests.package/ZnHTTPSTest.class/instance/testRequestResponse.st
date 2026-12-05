testing
testRequestResponse
	| query stream request response numberOfRetriesRemaining completed |
	self ensureSocketStreamFactory.
	self isNativeSSLPluginPresent ifFalse: [ ^ self ].
	query := 'Smalltalk'.
	numberOfRetriesRemaining := self class numberOfRetries.
	completed := false.
	request := response := nil.
	[ numberOfRetriesRemaining > 0 ] whileTrue: [
		[
			stream := ZdcSecureSocketStream openConnectionToHostNamed: self duckDuckGo port: 443.
			stream timeout: self class timeout.
			response := [
				request := ZnRequest get: (ZnUrl new scheme: #https; host: self duckDuckGo; queryAt: 'q' put: query).
				stream connect.
				request writeOn: stream.
				stream flush.
				ZnResponse readFrom: stream ] ensure: [ stream close ].
			completed := true.
			numberOfRetriesRemaining := 0 ]
				on: NetworkError 
				do: [ :exception | 
					completed := exception.
					self class retryDelay seconds wait.
					numberOfRetriesRemaining := numberOfRetriesRemaining - 1 ] ].
	self assert: completed.
	self assert: response isSuccess.
	self assert: (response contents includesSubstring: 'Duck').   
	self assert: (response contents includesSubstring: query).