private
withStreamingServerDo: block
	"Evaluate block with a client, a server, and the collection of the paths that the server was asked for."

	self withServerDo: [ :server | | client paths body responses |
		paths := OrderedCollection new.
		body := ZnEntity text: (String new: 100000 withAll: $z).
		responses := Dictionary new
			at: 'missing' put: (ZnResponse notFound: server localUrl);
			at: 'redirect' put: (ZnResponse redirect: 'plain');
			at: 'none' put: (ZnResponse noContent headers: ZnHeaders new; yourself);
			at: 'chunked' put: ((ZnResponse ok: body) setTransferEncodingChunked; yourself);
			at: 'zipped' put: ((ZnResponse ok: body) setTransferEncodingChunked; setContentEncodingGzip; yourself);
			yourself.
		server onRequestRespond: [ :request |
			paths add: request uri lastPathSegment.
			responses at: paths last ifAbsent: [ ZnResponse ok: body ] ].
		client := ZnClient new.
		[ block value: client value: server value: paths ] ensure: [ client close ] ]