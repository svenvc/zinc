tests
testAccessOutsideDirectory
	ZnServer withOSAssignedPortDo: [ :server | | staticFileServerDelegate indexHtml |
		(staticFileServerDelegate := ZnStaticFileServerDelegate new)
			directory: 'web'.
		server delegate: staticFileServerDelegate.
		"We can access index.html"
		indexHtml := ZnClient new beOneShot get: server localUrl.
		self assert: indexHtml equals: self indexHtml.
		"We cannot access any file outside our directory"
		self assert: 'small.html' asFileReference exists.
		self deny: 'web/small.html' asFileReference exists.
		self deny: (ZnClient new beOneShot get: server localUrl / 'small.html'; yourself) isSuccess.
		self deny: (ZnClient new beOneShot get: server localUrl / '..' / 'small.html'; yourself) isSuccess.
		self deny: (ZnClient new beOneShot get: server localUrl / '%2e%2e' / 'small.html'; yourself) isSuccess.
		self deny: (ZnClient new beOneShot get: server localUrl / '%2f%2e%2e' / 'small.html'; yourself) isSuccess ]