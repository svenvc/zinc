private
readEntityWith: entityReader
	"Some responses never have a body, whatever their headers say"

	(self isInformational or: [ self isNoContent or: [ self isNotModified ] ])
		ifFalse: [ super readEntityWith: entityReader ]