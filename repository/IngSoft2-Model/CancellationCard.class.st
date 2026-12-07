Class {
	#name : 'CancellationCard',
	#superclass : 'Card',
	#instVars : [
		'cardToCancel'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
CancellationCard >> applyEffectFrom: aCardOwner to: aCardTarget in: aGame [

	self checkCardToCancelIsActiveIn: aGame.
	self cancellationWhenCardToCancelIsAAllianceCardOf: aGame.
	aGame discardActiveCard: cardToCancel.
]

{ #category : 'testing' }
CancellationCard >> cancellationWhenCardToCancelIsAAllianceCardOf: aGame [

	cardToCancel disableAllianceIn: aGame.
]

{ #category : 'as yet unclassified' }
CancellationCard >> checkCardToCancelIsActiveIn: aGame [

	(cardToCancel isActiveIn: aGame) ifFalse: [
		Error signal: 'Only an active permanent card can be cancelled' ]
]

{ #category : 'as yet unclassified' }
CancellationCard >> selectedCard: aCard [

	cardToCancel := aCard.
]

{ #category : 'testing' }
CancellationCard >> useFrom: aCardOwner to: aCardTarget in: aGame [

	self checkCardToCancelIsActiveIn: aGame.
	self applyEffectFrom: aCardOwner to: aCardTarget in: aGame.
	aGame discard: self from: aCardOwner.
	aGame lastPlayedCardWas: self.
]
