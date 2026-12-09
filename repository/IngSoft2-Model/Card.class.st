Class {
	#name : 'Card',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
Card >> applyEffectFrom: aCardOwner to: aCardTarget in: aGame [

	self subclassResponsibility
]

{ #category : 'testing' }
Card >> consumptionFactor [ 
	^ 1.
]

{ #category : 'testing' }
Card >> disableAllianceIn: aGame [
	
	^ self.
]

{ #category : 'testing' }
Card >> isActiveIn: aGame [

	^ aGame isAnyShipAffectedBy: self
]

{ #category : 'testing' }
Card >> leaveTheHandOf: aCardOwner in: aGame [

	self subclassResponsibility
]

{ #category : 'testing' }
Card >> shipRanOutOfFuelIn: aGame [

	^ self
]

{ #category : 'testing' }
Card >> useFrom: aCardOwner to: aCardTarget in: aGame [

	self applyEffectFrom: aCardOwner to: aCardTarget in: aGame.
	self leaveTheHandOf: aCardOwner in: aGame.
	aGame lastPlayedCardWas: self
]
