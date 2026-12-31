*Zinc-Tests
testSaveContentsToFile
	ZnServer withOSAssignedPortDo: [ :server |
		| url target result numbers |
		server delegate map: 'numbers.txt' to: [ :request |
			ZnResponse ok: (ZnEntity text: (String streamContents: [ :out | 1 to: 10 do: [ :i | out print: i; lf ] ])) ].
		url := server localUrl / 'numbers.txt'.
		target := Path * 'numbers.txt'.
		ZnFileSystemUtils deleteIfExists: target.
		result := url saveContentsToFile: target.
		self assert: result exists.
		numbers := result readStreamDo: [ :in | in upToEnd ].
		numbers := numbers lines collect: [ :each | each asInteger ].
		self assert: (numbers allSatisfy: [ :each | each isInteger ]).
		ZnFileSystemUtils deleteIfExists: result ]