private
withChunkSizesDo: block
	"Evaluate block with bytes that are all different, and with their encoding in chunks, for several lists of chunk sizes"

	#( (15 5) (5 15) (5 5 5) (1 9 3 3 12 1) ) do: [ :sizes | | data chunked |
		data := (1 to: sizes sum) asByteArray.
		chunked := ByteArray streamContents: [ :out | | stream source |
			stream := ZnChunkedWriteStream on: out.
			source := data readStream.
			sizes do: [ :size | stream nextPutAll: (source next: size) ].
			stream finish ].
		block value: data value: chunked ]