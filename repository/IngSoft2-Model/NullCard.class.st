Class {
	#name : 'NullCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
NullCard >> applyEffectFrom: aCardOwner to: aCardTarget in: aGame [

	Error signal: 'Theres no last card play. Invalid ReDo card'
]
