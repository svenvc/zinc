initialize-release
initialize
	super initialize.
	self authorizationEndpoint: 'https://www.amazon.com/ap/oa'.
	self tokenEndpoint: 'https://api.amazon.com/auth/o2/token'.