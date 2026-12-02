Class {
	#name : 'RepeatCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
RepeatCard >> applyEffectFrom: aCardOwner to: aCardTarget in: aGame [

	aGame applyLastEffectTo: aCardTarget.
]

{ #category : 'testing' }
RepeatCard >> useFrom: aCardOwner to: aCardTarget in: aGame [

	self applyEffectFrom: aCardOwner to: aCardTarget in: aGame. 
	aGame discard: self from: aCardOwner.
	aGame lastPlayedCardWas: self.
]
