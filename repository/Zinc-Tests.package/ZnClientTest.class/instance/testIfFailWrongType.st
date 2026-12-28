testing
testIfFailWrongType
	self withServerDo: [ :server |
		| client |
		(client := self httpClient)
			beOneShot;
			accept: ZnMimeType imagePng;
			enforceAcceptContentType: true;
			url: server localUrl / #small;
			ifFail: [ :exception |
				^ self assert: (exception isKindOf: ZnUnexpectedContentType) ];
			get.
		self fail ]