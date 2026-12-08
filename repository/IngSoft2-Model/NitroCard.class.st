Class {
	#name : 'NitroCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
NitroCard >> applyEffectFrom: aCardOwner to: aCardTarget in: aGame [

	aGame applyACardEffect: NitroEffect new to: aCardTarget.
]

{ #category : 'testing' }
NitroCard >> consumptionFactor [ 

	^ 1
]

{ #category : 'testing' }
NitroCard >> useFrom: aCardOwner to: aCardTarget in: aGame [

	self applyEffectFrom: aCardOwner to: aCardTarget in: aGame.
	aGame discard: self from: aCardOwner.
	aGame lastPlayedCardWas: self.
]
