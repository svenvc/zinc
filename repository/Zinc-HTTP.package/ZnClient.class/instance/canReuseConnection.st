private
canReuseConnection
	self isConnected ifFalse: [ ^ false ].
	lastUsed ifNil: [ ^ false ].
	"The rest of an unread body would be taken for the next response"
	response isConsumed ifFalse: [ ^ false ].
	^ Time totalSeconds - lastUsed < self connectionReuseTimeout