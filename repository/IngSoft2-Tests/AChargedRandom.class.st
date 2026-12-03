Class {
	#name : 'AChargedRandom',
	#superclass : 'Object',
	#instVars : [
		'chargedValue'
	],
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'as yet unclassified' }
AChargedRandom class >> alwaysReturning: aValue [ 
	^ self new initializeWith: aValue.
]

{ #category : 'initialization' }
AChargedRandom >> initializeWith: aValue [ 
	chargedValue := aValue.
]

{ #category : 'accessing' }
AChargedRandom >> next [
	^ chargedValue 
]

{ #category : 'accessing' }
AChargedRandom >> nextInteger: aNumber [
	^ chargedValue 
]
