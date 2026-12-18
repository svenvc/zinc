private
normalizeHeaderKey: string
	"Test string to see if it has proper header key capitalization,
	if true, return string, if not, return a properly capitalized copy"

	| key |
	key := string asString.
	"Optimization: if string is a know,, properly capitalized header, use it as is"
	(CommonHeaders includes: key)
		ifTrue: [ ^ key ].
	^ (ZnUtils isCapitalizedString: key)
		ifTrue: [ key ]
		ifFalse: [ ZnUtils capitalizeString: key ]