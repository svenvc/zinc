testing
testDownloadSmallHTML
	self withServerDo: [ :server |
		| url fileName client |
		url := server localUrl / #small.
		fileName := url pathSegments last.
		ZnFileSystemUtils deleteIfExists: fileName.
		[
			"First download to a directory"
			(client := self httpClient)
				url: url;
				downloadTo: ZnFileSystemUtils defaultDirectoryPath.
			self assert: client isSuccess.
			self assert: client response contentType equals: ZnMimeType textHtml.
			ZnFileSystemUtils
				readStreamFor: fileName
				do: [ :stream | self assert: (stream upToEnd includesSubstring: 'Small') ].
			ZnFileSystemUtils deleteIfExists: fileName.
			"Second download to an explicitly named file"
			client
				url: url;
				downloadTo: fileName.
			self assert: client isSuccess.
			self assert: client response contentType equals: ZnMimeType textHtml.
			ZnFileSystemUtils
				readStreamFor: fileName
				do: [ :stream | self assert: (stream upToEnd includesSubstring: 'Small') ].
			client close ]
			ensure: [ ZnFileSystemUtils deleteIfExists: fileName ] ]