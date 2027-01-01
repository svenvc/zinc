testing
isConsumed
	"Return true if nothing of me is left to read on the connection that I came from."

	^ self hasEntity not or: [ self entity isConsumed ]