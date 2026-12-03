Class {
	#name : 'CardGenerator',
	#superclass : 'Object',
	#instVars : [
		'probabilities'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
CardGenerator class >> basedOn: someProbabilities [
	^ self new initializeBasedOn: someProbabilities.
]

{ #category : 'initialization' }
CardGenerator >> initializeBasedOn: someProbabilities [

	probabilities := someProbabilities.
]

{ #category : 'as yet unclassified' }
CardGenerator >> pick [
	^ probabilities at: 1.
]
