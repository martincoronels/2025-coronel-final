Class {
	#name : 'AllianceCard',
	#superclass : 'Card',
	#instVars : [
		'owner',
		'target'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
AllianceCard >> applyEffectFrom: aCardOwner to: aCardTarget in: aGame [

	aGame isShipSupposedToPLay: aCardOwner.
	aGame ally: aCardOwner with: aCardTarget.
	self remember: aCardOwner and: aCardTarget.
]

{ #category : 'testing' }
AllianceCard >> disableAllianceIn: aGame [
	
	aGame disableAllianceBetween: owner and: target.
	
	 
]

{ #category : 'testing' }
AllianceCard >> isActiveIn: aGame [

	^ (aGame alliesOf: owner) includes: target
]

{ #category : 'testing' }
AllianceCard >> remember: aCardOwner and: aCardTarget [

	owner := aCardOwner.
	target := aCardTarget.
]

{ #category : 'testing' }
AllianceCard >> useFrom: aCardOwner to: aCardTarget in: aGame [

	self applyEffectFrom: aCardOwner to: aCardTarget in: aGame.
	aGame eliminate: self from: aCardOwner.
	aGame lastPlayedCardWas: self.
]
