testing
testChunkedTransferCodings
	| input read |
	input := '3' , String crlf , 'con' , String crlf , '0' , String crlf , String crlf.
	read := [ :lines |
		(ZnEntityReader new
			headers: (ZnHeaders readFrom: (lines , String crlf , String crlf) readStream);
			stream: input asByteArray readStream;
			allowReadingUpToEnd;
			readEntity) contents asString ].
	{
		'Transfer-Encoding: Chunked'.
		'Transfer-Encoding:' , String tab , 'chunked' , String tab.
		'Transfer-Encoding: gzip, chunked'.
		'Transfer-Encoding: gzip' , String crlf , 'Transfer-Encoding: chunked' }
		do: [ :lines | self assert: (read value: lines) equals: 'con' ].
	self assert: (read value: 'Transfer-Encoding: ChunkedExample') equals: input