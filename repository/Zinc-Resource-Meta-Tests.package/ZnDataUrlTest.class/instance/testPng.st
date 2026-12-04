tests
testPng
	"A 1x1 transparent PNG"
	| pngBytes dataUrl representation |
	pngBytes := 'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==' base64Decoded.
	dataUrl := ZnDataUrl bytes: pngBytes type: ZnMimeType imagePng.
	representation := dataUrl printString.
	dataUrl := ZnDataUrl fromString: representation.
	self assert: dataUrl data equals: pngBytes