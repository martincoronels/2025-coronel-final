Class {
	#name : 'NitroCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
NitroCard >> useFrom: aCardOwner to: aCardTarget in: aGame [

	aGame applyACardEffect: NitroEffect new to: aCardTarget.
	aGame discard: self from: aCardOwner.
]
