public
handleAuthenticationCallback: aParameterDictionary 

	| code url oauthResponse |
	
	self validateAuthenticationState: (aParameterDictionary at: 'state').

	code := aParameterDictionary at: 'code' ifAbsent: [ ^nil ].

	url := (ZnUrl fromString: self tokenEndpoint)
		queryAt: 'grant_type' put: 'authorization_code' ;
		queryAt: 'client_id' put: self consumerData key ;
		queryAt: 'client_secret' put: self consumerData secret ;
		queryAt: 'code' put: code;
		yourself.
	
	oauthResponse := ZnClient new get: url.
	
	accessToken := (self fieldDictionaryFrom: oauthResponse) at: 'access_token'.