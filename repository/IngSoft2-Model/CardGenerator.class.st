Class {
	#name : 'CardGenerator',
	#superclass : 'Object',
	#instVars : [
		'probabilities',
		'randomGenerator'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
CardGenerator class >> basedOn: someProbabilities [
	^ self new initializeBasedOn: someProbabilities drawnBy: Random new.
]

{ #category : 'as yet unclassified' }
CardGenerator class >> basedOn: someProbabilities drawnBy: aRandomGenerator [ 
	^ self new initializeBasedOn: someProbabilities drawnBy: aRandomGenerator.
]

{ #category : 'initialization' }
CardGenerator >> initializeBasedOn: someProbabilities drawnBy: aRandomGenerator [ 
	probabilities := someProbabilities.
	randomGenerator := aRandomGenerator.
]

{ #category : 'as yet unclassified' }
CardGenerator >> pick [

	| randomValue winningLimit |
	randomValue := randomGenerator next.
	winningLimit := probabilities keys asSortedCollection
		                detect: [ :limit | randomValue < limit ].

	^ (probabilities at: winningLimit) deepCopy.
]
