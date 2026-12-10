Class {
	#name : 'ReDoCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
ReDoCard >> useFrom: aCardOwner to: aCardTarget in: aGame [

	aGame lastPlayedCard applyEffectFrom: aCardOwner to: aCardTarget in: aGame.
	aGame discard: self from: aCardOwner
]
