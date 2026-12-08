Class {
	#name : 'LeakCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
LeakCard >> applyEffectFrom: aCardOwner to: aCardTarget in: aGame [

	aGame isShipSupposedToPLay: aCardOwner.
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

{ #category : 'testing' }
LeakCard >> useFrom: aCardOwner to: aCardTarget in: aGame [

	self applyEffectFrom: aCardOwner to: aCardTarget in: aGame. 
	aGame eliminate: self from: aCardOwner.
	aGame lastPlayedCardWas: self.
]
