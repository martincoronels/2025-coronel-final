Class {
	#name : 'AccelerationCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
AccelerationCard >> applyEffectFrom: aCardOwner to: aCardTarget in: aGame [

	aGame isShipSupposedToPLay: aCardOwner.
	aGame applyToAllSpaceShips: self.
]

{ #category : 'testing' }
AccelerationCard >> effect [

	^ 1
]

{ #category : 'testing' }
AccelerationCard >> useFrom: aCardOwner to: aCardTarget in: aGame [

	self applyEffectFrom: aCardOwner to: aCardTarget in: aGame.
	aGame eliminate: self from: aCardOwner.
	aGame lastPlayedCardWas: self.
]
