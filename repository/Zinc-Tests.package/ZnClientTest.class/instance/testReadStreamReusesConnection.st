testing
testReadStreamReusesConnection
	#('plain' 'chunked' 'zipped') do: [ :path |
		self withStreamingServerDo: [ :client :server :paths | | connection |
			client streaming: true; get: server localUrl / path.
			self assert: client contents upToEnd size equals: 100000.
			connection := client connection.
			client get: server localUrl / 'none'.
			self assert: client connection identicalTo: connection.
			"There was no body to read"
			client get: server localUrl / 'plain'.
			self assert: client connection identicalTo: connection.
			self assert: paths asArray equals: { path. 'none'. 'plain' } ] ]