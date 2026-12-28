testing
testPartlyReadStreamSendsNextRequestOnce
	#('plain' 'chunked') do: [ :path |
		self withStreamingServerDo: [ :client :server :paths |
			client streaming: true; get: server localUrl / path.
			self assert: (client contents next: 10) size equals: 10.
			client streaming: false; url: server localUrl / 'order'; post.
			self assert: client isSuccess.
			self assert: paths asArray equals: { path. 'order' } ] ]