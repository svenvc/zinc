testing
isChunked
	| transferEncoding |
	transferEncoding := self headers at: 'Transfer-Encoding' ifAbsent: [ ^ false ].
	"The header can be repeated, and each one can list several codings"
	transferEncoding isArray ifFalse: [ transferEncoding := { transferEncoding } ].
	^ transferEncoding anySatisfy: [ :each |
		(each splitOn: $,) anySatisfy: [ :coding |
			(coding copyUpTo: $;) trimBoth sameAs: 'chunked' ] ]