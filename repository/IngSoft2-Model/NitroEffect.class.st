Class {
	#name : 'NitroEffect',
	#superclass : 'Object',
	#instVars : [
		'numberOfThrows'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'initialization' }
NitroEffect >> consumptionFactor [ 

	^ 1
]

{ #category : 'initialization' }
NitroEffect >> effect [

	numberOfThrows := numberOfThrows + 1.
	numberOfThrows > 3 ifTrue: [ ^ 0 ].
	^ 3
]

{ #category : 'initialization' }
NitroEffect >> initialize [

	numberOfThrows := 0
]

{ #category : 'initialization' }
NitroEffect >> shipRanOutOfFuelIn: aGame [

	^ self
]
