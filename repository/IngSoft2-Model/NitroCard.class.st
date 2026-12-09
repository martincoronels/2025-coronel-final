Class {
	#name : 'NitroCard',
	#superclass : 'InstantCard',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
NitroCard >> applyEffectFrom: aCardOwner to: aCardTarget in: aGame [

	aGame applyACardEffect: NitroEffect new to: aCardTarget.
]
