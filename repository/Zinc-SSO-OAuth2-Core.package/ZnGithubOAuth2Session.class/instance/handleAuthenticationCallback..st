public
handleAuthenticationCallback: aParameterDictionary
	
	| code tokenRequest client tokenResponse |
	
	self validateAuthenticationState: (aParameterDictionary at: 'state').
	
	code := aParameterDictionary at: 'code' ifAbsent: [ ^ nil ].

	tokenRequest  := (ZnRequest post: (ZnUrl fromString: self tokenEndpoint))
		entity: (ZnApplicationFormUrlEncodedEntity new
			at: 'code' put: code;
			at: 'redirect_uri' put: self redirectUrl;
			at: 'client_id' put: self consumerData key;
			at: 'client_secret' put: self consumerData secret;
			yourself);
		yourself.
	tokenRequest headers at: 'Accept' put: 'application/json'.

	client := ZnClient new.
	tokenResponse := [ client request: tokenRequest; post ] ensure: [ client close ].

	self updateTokens: (NeoJSONReader fromString: tokenResponse).
