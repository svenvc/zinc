testing
testByteOrderMarkNotIgnoredDoesNotSwapEndianness
	| utf16Encoder utf16Result utf32Encoder |
	utf16Encoder := ZnCharacterEncoder newForEncoding: 'utf16be'.
	utf16Encoder ignoreByteOrderMark: false.
	utf16Result := utf16Encoder decodeBytes: (ByteArray readHexFrom: ('00FB FEFF 00FB FFFE 00FB' reject: #isSeparator)).
	self
		assert: (utf16Result asArray collect: [ :each | each codePoint printStringBase: 16 nDigits: 4 ])
		equals: #( '00FB' 'FEFF' '00FB' 'FFFE' '00FB' ).
	self assert: utf16Encoder isBigEndian.

	utf32Encoder := ZnCharacterEncoder newForEncoding: 'utf32be'.
	utf32Encoder ignoreByteOrderMark: false.
	self
		should: [ utf32Encoder decodeBytes: (ByteArray readHexFrom: ('000000FB FFFE0000 000000FB' reject: #isSeparator)) ]
		raise: ZnCharacterEncodingError.
	self assert: utf32Encoder isBigEndian
