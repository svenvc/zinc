testing
testGzippedChunkedAcrossBuffer
	"GZipReadStream reads 65536 bytes at a time. The checksum and the size at the end of these bodies cross that limit"

	65510 to: 65524 do: [ :size |
		| data crc body input reader |
		data := ByteArray new: size withAll: 97.
		crc := (ZipWriteStream updateCrc: 16rFFFFFFFF from: 1 to: size in: data) bitXor: 16rFFFFFFFF.
		body := ByteArray streamContents: [ :out |
			out nextPutAll: #[ 31 139 8 0 0 0 0 0 0 255 1 ].
			{ size. size bitXor: 16rFFFF } do: [ :each | 1 to: 2 do: [ :i | out nextPut: (each byteAt: i) ] ].
			out nextPutAll: data.
			{ crc. size } do: [ :each | 1 to: 4 do: [ :i | out nextPut: (each byteAt: i) ] ] ].
		input := (body size printStringBase: 16) , String crlf , body asString , String crlf , '0' , String crlf , String crlf.
		(reader := ZnEntityReader new)
			headers: (ZnHeaders new at: 'Transfer-Encoding' put: 'chunked'; at: 'Content-Encoding' put: 'gzip'; yourself);
			stream: input asByteArray readStream.
		self assert: reader readEntity contents equals: data ]