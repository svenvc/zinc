testing
isConsumed
	"Return true if my body was read to its end, so that the connection it came from can be used again.
	Without a transfer stream, only the closing of the connection marks the end of my body."

	^ transferStream isNotNil and: [ transferStream isConsumed ]