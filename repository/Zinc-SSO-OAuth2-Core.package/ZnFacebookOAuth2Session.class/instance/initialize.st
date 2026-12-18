initialize-release
initialize
	super initialize.
	self authorizationEndpoint: 'https://graph.facebook.com/oauth/authorize'.
	self tokenEndpoint: 'https://graph.facebook.com/oauth/access_token'.