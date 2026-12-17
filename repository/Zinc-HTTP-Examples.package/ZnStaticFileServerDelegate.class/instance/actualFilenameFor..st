private
actualFilenameFor: uri
	| subElements subDir entry reference |
	(uri isEmpty and: [ self prefix isEmpty ]) 
		ifTrue: [ ^ self indexFileIn: self directory ].
	(self prefix isEmpty or: [ uri isEmpty not and: [ uri pathSegments beginsWith: self prefix ] ]) 
		ifFalse: [ ^ nil ].
	subElements := (uri pathSegments allButFirst: self prefix size) reject: [ :each | each = $/ ].
	subDir := (subElements ifNotEmpty: #allButLast ifEmpty: [ #() ]) 
		inject: self directory 
		into: [ :parent :sub | | file |
			(file := parent / sub) exists
				ifTrue: [ file ]
				ifFalse: [ ^ nil ] ]. 
	entry := subElements isEmpty
		ifTrue: [ subDir entry ]
		ifFalse: [ | file |
			 (file := subDir / subElements last) exists
				ifTrue: [ file entry ]
				ifFalse: [ ^ nil ] ].
	reference := entry reference canonicalize.
	(reference = self directory asAbsolute or: [ self directory asAbsolute containsReference: reference ]) 
		ifFalse: [ ^ nil ].
	^ reference isDirectory
		ifTrue: [ self indexFileIn: reference ]
		ifFalse: [ reference fullName ]