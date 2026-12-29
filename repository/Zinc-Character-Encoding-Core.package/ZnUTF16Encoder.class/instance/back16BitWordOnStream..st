private
back16BitWordOnStream: stream
	| firstByte secondByte |
	secondByte := stream back.
	firstByte := stream back.
	^ self isBigEndian
		ifTrue: [ secondByte + (firstByte << 8) ]
		ifFalse: [ firstByte + (secondByte << 8) ]