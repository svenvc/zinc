crc
verifyCrc
	| storedCrc |
	"The checksum and what follows it can be beyond the bytes read so far"
	self moveSourceToFront.
	storedCrc := super verifyCrc.
	"Another member can follow"
	state = StateNoMoreData
		ifTrue: [ [ sourceStream atEnd ] whileFalse: [ sourceStream next ] ].
	^ storedCrc