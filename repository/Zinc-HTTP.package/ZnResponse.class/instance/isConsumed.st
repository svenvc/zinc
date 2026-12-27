testing
isConsumed
	"Return true if nothing of me is left to read on the connection that I came from.
	Some responses never have a body, whatever their headers say, see #readEntityFrom:"

	^ self hasEntity not
		or: [ self entity isConsumed
		or: [ self isInformational or: [ self isNoContent or: [ self isNotModified ] ] ] ]