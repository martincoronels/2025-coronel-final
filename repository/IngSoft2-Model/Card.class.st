Class {
	#name : 'Card',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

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
Card >> shipRanOutOfFuelIn: aGame [

	^ self
]
