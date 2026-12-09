Class {
	#name : 'RepeatCard',
	#superclass : 'InstantCard',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
RepeatCard >> applyEffectFrom: aCardOwner to: aCardTarget in: aGame [

	aGame applyLastEffectTo: aCardTarget.
]
