tests
testUTF16ReadStreamBack
	"Characters above 16rFFFF are encoded as two words, going back has to skip both"

	| string |
	string := #( 97 16r1F600 233 16r1F601 16r1F602 16r20AC 98 ) collect: [ :each | each asCharacter ] as: WideString.
	{ ZnUTF16Encoder new beBigEndian; yourself. ZnUTF16Encoder new beLittleEndian; yourself } do: [ :encoder | | bytes |
		bytes := encoder encodeString: string.
		{ bytes readStream. ZnBufferedReadStream on: bytes readStream. (ZnBufferedReadStream on: bytes readStream) sizeBuffer: 3; yourself } do: [ :source | | stream |
			stream := ZnCharacterReadStream on: source encoding: encoder.
			string do: [ :each |
				self assert: stream next equals: each.
				stream back.
				self assert: stream next equals: each ].
			string reverseDo: [ :each |
				stream back.
				self assert: stream peek equals: each ].
			self assert: stream upToEnd equals: string ] ]