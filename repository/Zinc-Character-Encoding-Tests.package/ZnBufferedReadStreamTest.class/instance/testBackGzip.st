tests
testBackGzip
	"The positions of a GZipReadStream are those in its window, which moves when a buffer is read from it"

	| data gzipped |
	data := ByteArray streamContents: [ :out |
		1 to: 50000 do: [ :each | out nextInt32Put: each * 7919 ] ].
	gzipped := ByteArray streamContents: [ :out |
		(GZipWriteStream on: out) nextPutAll: data; finish ].
	#( 100 40000 100000 150000 ) do: [ :count | | stream |
		stream := ZnBufferedReadStream on: (GZipReadStream on: gzipped).
		stream next: count.
		count to: count - 9 by: -1 do: [ :each |
			self assert: stream back equals: (data at: each) ].
		self assert: (stream next: 100) equals: (data copyFrom: count - 9 to: count + 90) ]