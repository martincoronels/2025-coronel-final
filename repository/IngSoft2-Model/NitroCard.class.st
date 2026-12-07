Class {
	#name : 'NitroCard',
	#superclass : 'Card',
	#instVars : [
		'numberOfTurns'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
NitroCard >> effect [
	self increaseTurn.
	(numberOfTurns > 3) ifTrue: [ ^ 0 ].
	^ 3.
]

{ #category : 'testing' }
NitroCard >> increaseTurn [

	numberOfTurns := numberOfTurns + 1.
	
	
	
	
]

{ #category : 'testing' }
NitroCard >> useFrom: aCardOwner to: aCardTarget in: aGame [

	numberOfTurns := 0.
	aGame applyACardEffect: self to: aCardTarget.
	aGame discard: self from: aCardOwner.
]
