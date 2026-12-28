testing
testIfFailNotFound
	self withServerDo: [ :server |
		| client |
		(client := self httpClient)
			beOneShot;
			url: server localUrl / 'non-existing';
			ifFail: [ :exception |
				^ self assert: (exception isKindOf: ZnHttpUnsuccessful) ];
			get.
		self assert: client isSuccess not.
		client
			enforceHttpSuccess: true;
			get.
		self fail ]