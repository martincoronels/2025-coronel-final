Class {
	#name : 'WormHoleCell',
	#superclass : 'Cell',
	#instVars : [
		'wormHoleFirstEntrance',
		'wormHoleSecondEntrance'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
WormHoleCell class >> on: aNumberOfCell between: firstEntrance and: secondEntrance [

	^ (self new) setUpOn: aNumberOfCell between: firstEntrance and: secondEntrance.
]

{ #category : 'initialization' }
WormHoleCell >> applyEffectTo: aShip of: aGame [

	(numberOfCell = wormHoleFirstEntrance ) ifTrue: [ aGame move: aShip by: (wormHoleSecondEntrance - wormHoleFirstEntrance) ].
	(numberOfCell = wormHoleSecondEntrance ) ifTrue: [ aGame move: aShip by: (wormHoleFirstEntrance - wormHoleSecondEntrance) ].	
]

{ #category : 'initialization' }
WormHoleCell >> setUpOn: aNumberOfCell between: firstEntrance and: secondEntrance [

	ships := OrderedCollection new.
	numberOfCell := aNumberOfCell.
	wormHoleFirstEntrance := firstEntrance.
	wormHoleSecondEntrance := secondEntrance.
]
