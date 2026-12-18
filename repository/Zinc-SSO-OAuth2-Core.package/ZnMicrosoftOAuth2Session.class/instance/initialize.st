initialize-release
initialize
	super initialize.
	self authorizationEndpoint: 'https://login.live.com/oauth20_authorize.srf'.
	self tokenEndpoint: 'https://login.live.com/oauth20_token.srf'.