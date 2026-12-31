*Zinc-Tests
testRetrieveContents
	ZnServer withOSAssignedPortDo: [ :server |
		| numbers |
		server delegate map: 'numbers.txt' to: [ :request |
			ZnResponse ok: (ZnEntity text: (String streamContents: [ :out | 1 to: 10 do: [ :i | out print: i; lf ] ])) ].
		numbers := (server localUrl / 'numbers.txt') retrieveContents.
		numbers := numbers lines collect: [ :each | each asInteger ].
		self assert: (numbers allSatisfy: [ :each | each isInteger ]).
		self should: [ (server localUrl / 'numbers-wrong.txt') retrieveContents ] raise: Error ]