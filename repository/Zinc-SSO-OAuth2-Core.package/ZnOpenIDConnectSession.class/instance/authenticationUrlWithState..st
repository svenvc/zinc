public
authenticationUrlWithState: aStateString

	^ (super authenticationUrlWithState: aStateString)
		queryAddAll: self extraAuthenticationParameters;
		yourself