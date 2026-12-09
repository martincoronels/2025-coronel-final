Class {
	#name : 'InstantCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
InstantCard >> leaveTheHandOf: aCardOwner in: aGame [

	aGame discard: self from: aCardOwner
]
