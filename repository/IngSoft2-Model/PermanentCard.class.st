Class {
	#name : 'PermanentCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
PermanentCard >> leaveTheHandOf: aCardOwner in: aGame [

	aGame eliminate: self from: aCardOwner
]
