Class {
	#name : 'Deck',
	#superclass : 'Object',
	#instVars : [
		'cardsToPlay',
		'discardPile',
		'randomGenerator'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
Deck class >> with: someCards [

	^ self with: someCards shuffledBy: Random new.
]

{ #category : 'as yet unclassified' }
Deck class >> with: someCards shuffledBy: aRandomGenerator [ 
	^ self new initializeWith: someCards shuffledBy: aRandomGenerator 
]

{ #category : 'as yet unclassified' }
Deck class >> withATotalNumberOfCardsOf: aNumberOfCards generatedWith: aCardGenerator [

	| cards |
	cards := OrderedCollection new.
	aNumberOfCards timesRepeat: [ cards add: aCardGenerator pick ]. 
	^ self with: cards.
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
Deck >> initializeWith: someCards shuffledBy: aRandomGenerator [ 
	cardsToPlay := someCards.
	discardPile := OrderedCollection new. 
	randomGenerator := aRandomGenerator.
]

{ #category : 'initialization' }
Deck >> pickCard [

	^ cardsToPlay removeAt: (randomGenerator nextInteger: cardsToPlay size)

]

{ #category : 'initialization' }
Deck >> refillFromDiscardPile [

    cardsToPlay addAll: discardPile.
    discardPile removeAll.



]
