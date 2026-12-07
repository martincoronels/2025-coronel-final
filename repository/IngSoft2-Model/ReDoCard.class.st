Class {
	#name : 'ReDoCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
ReDoCard >> useFrom: aCardOwner to: aCardTarget in: aGame [

	| lastCardPlayed |
	
	lastCardPlayed := self wasACardPreviouslyPlayedIn: aGame.
	lastCardPlayed applyEffectFrom: aCardOwner to: aCardTarget in: aGame.
	aGame discard: self from: aCardOwner.
]

{ #category : 'testing' }
ReDoCard >> wasACardPreviouslyPlayedIn: aGame [

	| lastCardPlayed |
	lastCardPlayed := aGame lastPlayedCard.
	(lastCardPlayed class = Card)
		ifTrue: [ Error signal: 'Theres no last card play. Invalid ReDo card' ] 
		ifFalse: [ ^ lastCardPlayed ].
]
