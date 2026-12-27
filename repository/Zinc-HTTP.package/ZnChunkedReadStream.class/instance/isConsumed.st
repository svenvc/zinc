testing
isConsumed
	"Return true if I was read up to and including the last, empty chunk. Unlike #atEnd, never wait for data."

	^ atEnd