comparing
= anObject
	"Unlike my superclass since Pharo 14, ignore the order of the keys:
	it is not significant for url query parameters, headers or form fields.
	The order of the multiple values of one key is significant.
	There is no need to redefine #hash, it does not depend on the order."

	self == anObject ifTrue: [ ^ true ].
	self class = anObject class ifFalse: [ ^ false ].
	self size = anObject size ifFalse: [ ^ false ].
	self keysDo: [ :key |
		(self at: key) = (anObject at: key ifAbsent: [ ^ false ])
			ifFalse: [ ^ false ] ].
	^ true