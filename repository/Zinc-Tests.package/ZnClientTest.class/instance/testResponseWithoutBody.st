testing
testResponseWithoutBody
	{ [ :client | ]. [ :client | client beBinary ]. [ :client | client streaming: true ] } do: [ :setup |
		#( 102 204 304 ) do: [ :code |
			self withServerDo: [ :server | | client connection |
				server onRequestRespond: [ :request |
					request uri lastPathSegment = 'none'
						ifTrue: [ (ZnResponse statusLine: (ZnStatusLine code: code)) setTransferEncodingChunked; yourself ]
						ifFalse: [ ZnResponse ok: (ZnEntity bytes: #[ 1 2 3 ]) ] ].
				client := ZnClient new timeout: 2; yourself.
				[ setup value: client.
					self assert: (client get: server localUrl / 'none') isNil.
					self assert: client response code equals: code.
					self assert: client entity isNil.
					connection := client connection.
					client get: server localUrl / 'some'.
					self assert: client entity contents equals: #[ 1 2 3 ].
					self assert: client connection identicalTo: connection ] ensure: [ client close ] ] ] ]