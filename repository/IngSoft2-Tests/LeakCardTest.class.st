Class {
	#name : 'LeakCardTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
LeakCardTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [ 

	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [:error | self assert: (error messageText ) equals: errorMessage]
]

{ #category : 'tests' }
LeakCardTest >> testWhenAShipAffectedByALeakCardAndANitroCardRunsOutOfFuelThenOnlyTheLeakCardEnds [
"7"
	| ships aShip aBoard oneDice dices aBigDice bigDices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aLeakCard aNitroCard |
	numberOfCells := 20.
	someProbabilities := Dictionary new
		                     at: 1
		                     put: (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 18
		          and: 19.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 4.
	dices := OrderedCollection with: oneDice.
	aBigDice := AChargedDice withATotalNumberOfFacesOf: 10.
	bigDices := OrderedCollection with: aBigDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: bigDices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aLeakCard := LeakCard new.
	aNitroCard := NitroCard new.
	cards := OrderedCollection with: aLeakCard with: aNitroCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aLeakCard from: aShip to: anotherShip.
	aGame playCard: aNitroCard from: aShip to: anotherShip.
	6 timesRepeat: [ aGame executeTurn ].

	self assert: (aGame positionOf: anotherShip) equals: 8
]

{ #category : 'tests' }
LeakCardTest >> testWhenAShipAffectedByALeakCardAndAnAccelerationCardRunsOutOfFuelThenOnlyTheLeakCardEnds [
"8"
	| ships aShip aBoard oneDice dices aBigDice bigDices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aLeakCard anAccelerationCard |
	numberOfCells := 20.
	someProbabilities := Dictionary new
		                     at: 1
		                     put: (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 18
		          and: 19.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	aBigDice := AChargedDice withATotalNumberOfFacesOf: 10.
	bigDices := OrderedCollection with: aBigDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: bigDices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aLeakCard := LeakCard new.
	anAccelerationCard := AccelerationCard new.
	cards := OrderedCollection with: aLeakCard with: anAccelerationCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aLeakCard from: aShip to: anotherShip.
	aGame playCard: anAccelerationCard from: aShip to: anotherShip.
	6 timesRepeat: [ aGame executeTurn ].

	self assert: (aGame positionOf: anotherShip) equals: 5
]

{ #category : 'tests' }
LeakCardTest >> testWhenAShipAffectedByALeakCardAndAnOverloadCardRunsOutOfFuelThenOnlyTheLeakCardEnds [
"6"
	| ships aShip aBoard oneDice dices aBigDice bigDices aSmallDice smallDices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aLeakCard anOverloadCard |
	numberOfCells := 20.
	someProbabilities := Dictionary new
		                     at: 1
		                     put: (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 18
		          and: 19.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	aBigDice := AChargedDice withATotalNumberOfFacesOf: 10.
	bigDices := OrderedCollection with: aBigDice.
	aSmallDice := AChargedDice withATotalNumberOfFacesOf: 1.
	smallDices := OrderedCollection with: aSmallDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: bigDices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: smallDices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aLeakCard := LeakCard new.
	anOverloadCard := OverloadCard new.
	cards := OrderedCollection with: aLeakCard with: anOverloadCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aLeakCard from: aShip to: anotherShip.
	aGame playCard: anOverloadCard from: aShip to: anotherShip.
	6 timesRepeat: [ aGame executeTurn ].

	self assert: (aGame positionOf: anotherShip) equals: 2
]

{ #category : 'tests' }
LeakCardTest >> testWhenAShipAffectedByALeakCardRunsOutOfFuelThenItsFuelConsumptionIsNoLongerDoubled [
"4"
	| ships aShip aBoard oneDice dices aBigDice bigDices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aLeakCard |
	numberOfCells := 20.
	someProbabilities := Dictionary new
		                     at: 1
		                     put: (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 18
		          and: 19.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	aBigDice := AChargedDice withATotalNumberOfFacesOf: 10.
	bigDices := OrderedCollection with: aBigDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: bigDices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aLeakCard := LeakCard new.
	cards := OrderedCollection with: aLeakCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aLeakCard from: aShip to: anotherShip.
	6 timesRepeat: [ aGame executeTurn ].

	self assert: (aGame currentFuelFor: anotherShip) equals: 3
]

{ #category : 'tests' }
LeakCardTest >> testWhenAShipAffectedByTwoLeakCardsRunsOutOfFuelThenBothLeakCardsEnd [
"5"
	| ships aShip aBoard oneDice dices aBigDice bigDices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aLeakCard anotherLeakCard |
	numberOfCells := 20.
	someProbabilities := Dictionary new
		                     at: 1
		                     put: (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 18
		          and: 19.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	aBigDice := AChargedDice withATotalNumberOfFacesOf: 10.
	bigDices := OrderedCollection with: aBigDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: bigDices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aLeakCard := LeakCard new.
	anotherLeakCard := LeakCard new.
	cards := OrderedCollection with: aLeakCard with: anotherLeakCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aLeakCard from: aShip to: anotherShip.
	aGame playCard: anotherLeakCard from: aShip to: anotherShip.
	6 timesRepeat: [ aGame executeTurn ].

	self assert: (aGame currentFuelFor: anotherShip) equals: 3
]

{ #category : 'tests' }
LeakCardTest >> testWhenAShipAndItsAllyRunOutOfFuelThenTheLeakCardOfTheAllyEnds [
"13"
	| ships aShip aBoard oneDice dices aSmallDice smallDices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aLeakCard anAllianceCard |
	numberOfCells := 10.
	someProbabilities := Dictionary new
		                     at: 1
		                     put: (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 7
		          and: 9.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	aSmallDice := AChargedDice withATotalNumberOfFacesOf: 1.
	smallDices := OrderedCollection with: aSmallDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: smallDices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: smallDices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aLeakCard := LeakCard new.
	anAllianceCard := AllianceCard new.
	cards := OrderedCollection with: aLeakCard with: anAllianceCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: anAllianceCard from: aShip to: anotherShip.
	aGame playCard: aLeakCard from: aShip to: anotherShip.
	aGame executeTurn.

	self deny: (aGame isAnyShipAffectedBy: aLeakCard)
]

{ #category : 'tests' }
LeakCardTest >> testWhenAShipIsAffectedByTwoLeakCardsThenItsFuelConsumptionIsQuadrupled [
"12"
	| ships aShip aBoard oneDice dices aBigDice bigDices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aLeakCard anotherLeakCard |
	numberOfCells := 10.
	someProbabilities := Dictionary new
		                     at: 1
		                     put: (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 7
		          and: 9.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	aBigDice := AChargedDice withATotalNumberOfFacesOf: 10.
	bigDices := OrderedCollection with: aBigDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: bigDices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: bigDices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aLeakCard := LeakCard new.
	anotherLeakCard := LeakCard new.
	cards := OrderedCollection with: aLeakCard with: anotherLeakCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aLeakCard from: aShip to: anotherShip.
	aGame playCard: anotherLeakCard from: aShip to: anotherShip.
	2 timesRepeat: [ aGame executeTurn ].

	self assert: (aGame currentFuelFor: anotherShip) equals: 8
]

{ #category : 'tests' }
LeakCardTest >> testWhenAShipUsesALeakCardThenAnotherShipsFuelConsumptionIsDoubled [
"1"
	| ships aShip aBoard oneDice dices aBigDice bigDices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aLeakCard |
	numberOfCells := 10.
	someProbabilities := Dictionary new
		                     at: 1
		                     put: (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 7
		          and: 9.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	aBigDice := AChargedDice withATotalNumberOfFacesOf: 10.
	bigDices := OrderedCollection with: aBigDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: bigDices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: bigDices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aLeakCard := LeakCard new.
	cards := OrderedCollection with: aLeakCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aLeakCard from: aShip to: anotherShip.
	aGame executeTurn.
	aGame executeTurn.

	self assert: (aGame currentFuelFor: anotherShip) equals: 14
]

{ #category : 'tests' }
LeakCardTest >> testWhenAShipUsesALeakCardThenItIsRemovedFromItsHand [
"2"
	| ships aShip aBoard oneDice dices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aLeakCard |
	numberOfCells := 10.
	someProbabilities := Dictionary new
		                     at: 1
		                     put: (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 7
		          and: 9.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aLeakCard := LeakCard new.
	cards := OrderedCollection with: aLeakCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aLeakCard from: aShip to: anotherShip.

	self deny: ((aGame cardManagerOf: aShip) hasInHand: aLeakCard)
]

{ #category : 'tests' }
LeakCardTest >> testWhenAShipUsesALeakCardWhenItsNotHisTurnThenIsInvalid [
"3"
	| ships aShip aBoard oneDice dices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aLeakCard |
	numberOfCells := 10.
	someProbabilities := Dictionary new
		                     at: 1
		                     put: (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 7
		          and: 9.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aLeakCard := LeakCard new.
	cards := OrderedCollection with: aLeakCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame executeTurn.

	self
		should: [ aGame playCard: aLeakCard from: aShip to: anotherShip ]
		raise: Error
		withMessageText: 'You can only play this card when its your turn'
]

{ #category : 'tests' }
LeakCardTest >> testWhenAShipUsesAReDoCardAfterALeakCardThenTheChosenShipsFuelConsumptionIsDoubled [
"9"
	| ships aShip aBoard oneDice dices aBigDice bigDices aGame anotherShip aThirdShip numberOfCells someProbabilities aCellGenerator cards aDeck aLeakCard aReDoCard |
	numberOfCells := 10.
	someProbabilities := Dictionary new
		                     at: 1
		                     put: (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 7
		          and: 9.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	aBigDice := AChargedDice withATotalNumberOfFacesOf: 10.
	bigDices := OrderedCollection with: aBigDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: bigDices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: bigDices.
	aThirdShip := Ship named: 'Axiom' withAChargeBasedOn: bigDices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.
	ships add: aThirdShip.

	aLeakCard := LeakCard new.
	aReDoCard := ReDoCard new.
	cards := OrderedCollection with: aLeakCard with: aReDoCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aLeakCard from: aShip to: anotherShip.
	aGame playCard: aReDoCard from: aShip to: aThirdShip.
	3 timesRepeat: [ aGame executeTurn ].

	self assert: (aGame currentFuelFor: aThirdShip) equals: 14
]

{ #category : 'tests' }
LeakCardTest >> testWhenAShipUsesCancellationCardOnALeakCardThenItsFuelConsumptionIsNoLongerDoubled [
"14"
	| ships aShip aBoard oneDice dices aBigDice bigDices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aLeakCard aCancellationCard |
	numberOfCells := 10.
	someProbabilities := Dictionary new
		                     at: 1
		                     put: (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 7
		          and: 9.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	aBigDice := AChargedDice withATotalNumberOfFacesOf: 10.
	bigDices := OrderedCollection with: aBigDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: bigDices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: bigDices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aLeakCard := LeakCard new.
	aCancellationCard := CancellationCard new.
	cards := OrderedCollection
		         with: aLeakCard
		         with: OverloadCard new
		         with: aCancellationCard
		         with: OverloadCard new.
	aDeck := Deck with: cards shuffledBy: (AChargedRandom alwaysReturning: 1).

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aLeakCard from: aShip to: anotherShip.
	aCancellationCard selectedCard: aLeakCard.
	aGame playCard: aCancellationCard from: anotherShip to: aShip.
	2 timesRepeat: [ aGame executeTurn ].

	self assert: (aGame currentFuelFor: anotherShip) equals: 17
]

{ #category : 'tests' }
LeakCardTest >> testWhenAnAllyLendsFuelToAShipAffectedByALeakCardThenTheAllyPaysTheDoubledConsumption [
"10"
	| ships aShip aBoard oneDice dices aBigDice bigDices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aLeakCard anAllianceCard |
	numberOfCells := 10.
	someProbabilities := Dictionary new
		                     at: 1
		                     put: (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 7
		          and: 9.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	aBigDice := AChargedDice withATotalNumberOfFacesOf: 10.
	bigDices := OrderedCollection with: aBigDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: bigDices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aLeakCard := LeakCard new.
	anAllianceCard := AllianceCard new.
	cards := OrderedCollection with: aLeakCard with: anAllianceCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: anAllianceCard from: aShip to: anotherShip.
	aGame playCard: aLeakCard from: aShip to: anotherShip.
	2 timesRepeat: [ aGame executeTurn ].

	self assert: (aGame currentFuelFor: aShip) equals: 11
]

{ #category : 'tests' }
LeakCardTest >> testWhenAnAllyLendsFuelToAShipAffectedByALeakCardThenTheLeakCardKeepsAffectingIt [
"11"
	| ships aShip aBoard oneDice dices aBigDice bigDices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aLeakCard anAllianceCard |
	numberOfCells := 10.
	someProbabilities := Dictionary new
		                     at: 1
		                     put: (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 7
		          and: 9.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	aBigDice := AChargedDice withATotalNumberOfFacesOf: 10.
	bigDices := OrderedCollection with: aBigDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: bigDices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aLeakCard := LeakCard new.
	anAllianceCard := AllianceCard new.
	cards := OrderedCollection with: aLeakCard with: anAllianceCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: anAllianceCard from: aShip to: anotherShip.
	aGame playCard: aLeakCard from: aShip to: anotherShip.
	2 timesRepeat: [ aGame executeTurn ].

	self assert: (aGame isAnyShipAffectedBy: aLeakCard)
]

{ #category : 'tests' }
LeakCardTest >> testWhenDeckIsEmptyThenAnExpiredLeakCardCanBeDrawnAtACardSpawnerCell [
"15"
	| ships aShip aBoard oneDice dices aBigDice bigDices aGame anotherShip numberOfCells cells cards aDeck aLeakCard |
	cells := OrderedCollection new.
	cells add: (NormalCell initializeCellOn: 1).
	cells add: (CardSpawnerCell initializeCellOn: 2).
	cells add: (NormalCell initializeCellOn: 3).
	cells add: (NormalCell initializeCellOn: 4).
	cells add: (NormalCell initializeCellOn: 5).
	cells add: (NormalCell initializeCellOn: 6).
	cells add: (NormalCell initializeCellOn: 7).
	numberOfCells := 7.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          whichAre: cells
		          andAWormHoleBetweenCells: 6
		          and: 7.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 1.
	dices := OrderedCollection with: oneDice.
	aBigDice := AChargedDice withATotalNumberOfFacesOf: 10.
	bigDices := OrderedCollection with: aBigDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: bigDices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aLeakCard := LeakCard new.
	cards := OrderedCollection with: aLeakCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aLeakCard from: aShip to: anotherShip.
	6 timesRepeat: [ aGame executeTurn ].

	self assert: ((aGame cardManagerOf: anotherShip) hasInHand: aLeakCard)
]
