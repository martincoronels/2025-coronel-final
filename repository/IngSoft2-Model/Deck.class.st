Class {
	#name : 'Deck',
	#superclass : 'Object',
	#instVars : [
		'cardsPerShip',
		'cardsToPlay',
		'discardPile'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
Deck class >> with: someCards [

	^ self new initializeWith: someCards.
]

{ #category : 'initialization' }
Deck >> dealCardTo: aCardManager [

    cardsToPlay ifEmpty: [
        self refillFromDiscardPile
    ].

    cardsToPlay ifNotEmpty: [
        aCardManager addASpecificCard: (self pickCard)
    ].




]

{ #category : 'initialization' }
Deck >> discard: aCard [

    discardPile add: aCard.



]

{ #category : 'initialization' }
Deck >> initializeWith: someCards [

	cardsToPlay := someCards.
	discardPile := OrderedCollection new.
]

{ #category : 'initialization' }
Deck >> pickCard [

	| cardPicked |
	cardPicked := cardsToPlay atRandom.
	
	cardsToPlay remove: cardPicked.

	^ cardPicked.

]

{ #category : 'initialization' }
Deck >> refillFromDiscardPile [

    cardsToPlay addAll: discardPile.
    discardPile removeAll.



]
