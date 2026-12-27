private
signalIncomplete
	"The stream ended before the last, empty chunk. Signal the error that a socket stream signals in the middle of a chunk."

	ConnectionClosed signal: 'Incomplete chunked body'