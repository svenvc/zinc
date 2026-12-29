tests
testWritingReset
	"Use a temporary file and delete it, so that the test leaves no file behind"

	| file writeStream readStream |
	readStream := writeStream := nil.
	file := (FileReference newTempFilePrefix: 'ZnBufferedWriteStreamTest-' suffix: '.txt') ensureCreateFile.
	[
		writeStream := file binaryWriteStream.
		writeStream nextPutAll: 'pedro'.
		writeStream reset.
		writeStream nextPutAll: 'pha'.
		writeStream close.

		readStream := file readStream.
		self assert: readStream contents equals: 'pharo' ] ensure: [
			readStream ifNotNil: [ readStream close ].
			file ensureDelete ]