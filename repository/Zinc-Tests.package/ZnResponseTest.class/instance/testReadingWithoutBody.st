testing
testReadingWithoutBody
	"These responses never have a body, whatever their headers say"

	#( 100 101 204 304 ) do: [ :code |
		#( readFrom: readBinaryFrom: readStreamingFrom: ) do: [ :selector | | stream response |
			stream := (ByteArray streamContents: [ :out |
				(ZnResponse statusLine: (ZnStatusLine code: code)) setTransferEncodingChunked; writeOn: out.
				out nextPutAll: 'next' asByteArray ]) readStream.
			response := ZnResponse perform: selector with: stream.
			self assert: response code equals: code.
			self deny: response hasEntity.
			self assert: stream upToEnd equals: 'next' asByteArray ] ]