public
authenticationUrlWithState: aStateString

	^ (super authenticationUrlWithState: aStateString)
		queryRemoveKey: 'response_type';
		yourself