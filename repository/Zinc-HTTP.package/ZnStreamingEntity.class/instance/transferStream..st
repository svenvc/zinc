initialize-release
transferStream: readStream
	"Set the stream that knows where my body ends on the connection.
	It differs from #stream when the body is compressed."

	transferStream := readStream