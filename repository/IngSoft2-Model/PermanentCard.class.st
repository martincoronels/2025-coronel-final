Class {
	#name : 'PermanentCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
PermanentCard >> useFrom: aCardOwner to: aCardTarget in: aGame [

	self applyEffectFrom: aCardOwner to: aCardTarget in: aGame.
	aGame eliminate: self from: aCardOwner.
	aGame lastPlayedCardWas: self
]
