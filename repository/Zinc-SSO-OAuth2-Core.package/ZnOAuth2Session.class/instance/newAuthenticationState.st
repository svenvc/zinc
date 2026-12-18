initialize-release
newAuthenticationState
	"Set a new internal state that I expect to come back in the callback"

	^ authenticationState := self secureRandomString