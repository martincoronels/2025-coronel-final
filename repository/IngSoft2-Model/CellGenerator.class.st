Class {
	#name : 'CellGenerator',
	#superclass : 'ProbabilisticGenerator',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'initialization' }
CellGenerator >> determineATypeOfCellOn: aCellNumber [

	^ self pick withPositionNumber: aCellNumber
]

{ #category : 'initialization' }
CellGenerator >> generateWormHoleEntryOn: aCellNumber between: firstEntrance and: secondEntrance [

	^ WormHoleCell on: aCellNumber between: firstEntrance and: secondEntrance.
]
