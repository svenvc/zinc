private
validateAuthenticationState: aStateString
	"Make sure the same state string that I started with and hold comes back"

	(self authenticationState isNil or: [ self authenticationState = aStateString ])
		ifFalse: [ self error: 'Invalid authentication state' ]