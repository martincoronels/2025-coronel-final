Class {
	#name : 'OverloadCard',
	#superclass : 'PermanentCard',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
OverloadCard >> applyEffectFrom: aCardOwner to: aCardTarget in: aGame [

	aGame isShipSupposedToPlay: aCardOwner.
	aGame applyACardEffect: self to: aCardTarget.
]

{ #category : 'as yet unclassified' }
OverloadCard >> effect [

	^ -2.
]
