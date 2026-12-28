private - protocol
getConnectionAndExecute
	| canReuseConnection |
	canReuseConnection := self canReuseConnection.
	"Until its response was read, my connection cannot serve another request:
	that one would get the answer to a request that was given up"
	lastUsed := nil.
	canReuseConnection
		ifTrue: [
			[ ^ self executeRequestResponse; cleanupConnection ]
				on: Error
				do: [ :exception | self logIgnoringExceptionOnReusedConnection: exception; close ] ].
	self newConnectionTo: request url.
	[ self executeRequestResponse ]
		ensure: [ self cleanupConnection ]