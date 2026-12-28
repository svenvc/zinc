testing
isConsumed
	"Return true if I was read up to my limit. Unlike #atEnd, never wait for data."

	^ position >= limit