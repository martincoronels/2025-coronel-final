Class {
	#name : 'LeakCard',
	#superclass : 'PermanentCard',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
LeakCard >> applyEffectFrom: aCardOwner to: aCardTarget in: aGame [

	aGame isShipSupposedToPlay: aCardOwner.
	aGame applyACardEffect: self to: aCardTarget
]

{ #category : 'testing' }
LeakCard >> consumptionFactor [

	^ 2
	
]

{ #category : 'testing' }
LeakCard >> effect [

	^ 0
	
]

{ #category : 'testing' }
LeakCard >> shipRanOutOfFuelIn: aGame [

	aGame discardActiveCard: self
]
