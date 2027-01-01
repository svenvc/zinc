accessing
position
	^ self atEnd
		ifTrue: [ totalSize ]
		ifFalse: [ totalSize - limit + position ]