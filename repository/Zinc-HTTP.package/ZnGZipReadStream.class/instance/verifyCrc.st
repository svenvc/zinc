crc
verifyCrc
	| storedCrc |
	storedCrc := super verifyCrc.
	"Another member can follow"
	state = StateNoMoreData
		ifTrue: [ [ sourceStream atEnd ] whileFalse: [ sourceStream next ] ].
	^ storedCrc