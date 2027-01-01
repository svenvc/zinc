tests
testParameterCase

	| mimeType programmatic |

	mimeType := ZnMimeType fromString: 'Content-type: multipart/mixed; Boundary="0__=4EBB090CDFA161078f9e8a93df938690918c4EBB090CDFA16107"'.
	self assert: (mimeType parameters includesKey: 'boundary').
	self assert: (mimeType parameterAt: 'Boundary') equals: '"0__=4EBB090CDFA161078f9e8a93df938690918c4EBB090CDFA16107"'.

	programmatic := ZnMimeType textPlain
		parameterAt: 'Charset' put: 'utf-8';
		yourself.
	self assert: programmatic equals: (ZnMimeType fromString: 'text/plain;charset=utf-8').
	self assert: (ZnMimeType main: 'text' sub: 'plain' parameters: (Dictionary with: 'CHARSET' -> 'utf-8')) equals: programmatic.
	programmatic removeParameter: 'CHARSET'.
	self deny: programmatic hasParameters