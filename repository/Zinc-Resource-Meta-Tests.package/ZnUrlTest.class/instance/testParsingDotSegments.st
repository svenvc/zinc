testing
testParsingDotSegments
	| url |

	"Plain dotted segments"	
	url := ZnUrl fromString: 'http://host/users/tom/../anna/secret.txt'.
	self assert: url pathSegments equals: #( 'users' 'anna' 'secret.txt' ) asOrderedCollection.
	url := ZnUrl fromString: 'http://host/users/tom/./../anna/secret.txt'.
	self assert: url pathSegments equals: #( 'users' 'anna' 'secret.txt' ) asOrderedCollection.
	url := ZnUrl fromString: 'http://host/users/tom/./..//anna/secret.txt'.
	self assert: url pathSegments equals: #( 'users' '' 'anna' 'secret.txt' ) asOrderedCollection.
	url := ZnUrl fromString: 'http://host/users/tom/%2e%2e/anna/secret.txt'.
	self assert: url pathSegments equals: #( 'users' 'anna' 'secret.txt' ) asOrderedCollection.

	"Percent encoded dotted segments"
	url := ZnUrl fromString: 'http://host/users/tom/%2e/%2e%2e/anna/secret.txt'.
	self assert: url pathSegments equals: #( 'users' 'anna' 'secret.txt' ) asOrderedCollection.
	url := ZnUrl fromString: 'http://host/users/tom/%2e%2f%2e%2e%2f/anna/secret.txt'.
	self assert: url pathSegments equals: #( 'users' 'tom' './../' 'anna' 'secret.txt' ) asOrderedCollection.

	"Encoded forward slash must not create new URL segments"
	url := ZnUrl fromString: 'http://host/users/a%2Fb/c'.
	self assert: url pathSegments equals: #( 'users' 'a/b' 'c' ) asOrderedCollection.

	"Encoded backslash must not create new URL segments"
	url := ZnUrl fromString: 'http://host/users/a%5Cb/c'.
	self assert: url pathSegments equals: #( 'users' 'a\b' 'c' ) asOrderedCollection.

	"Double-encoded dot segments must not be decoded recursively"
	url := ZnUrl fromString: 'http://host/users/%252e%252e/secret.txt'.
	self assert: url pathSegments equals: #( 'users' '%2e%2e' 'secret.txt' ) asOrderedCollection