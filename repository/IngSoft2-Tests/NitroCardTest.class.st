Class {
	#name : 'NitroCardTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
NitroCardTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [ 

	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [:error | self assert: (error messageText ) equals: errorMessage]
]

{ #category : 'tests' }
NitroCardTest >> testWhenANitroIncreasesAThrowThenItCountsToPassAHyperGravityCell [
"7"
	| aGame aBoard aShip anotherShip ships oneDice dices numberOfCells cells cards aDeck aNitroCard |
	cells := OrderedCollection new.
	cells add: (NormalCell initializeCellOn: 1).
	cells add: (NormalCell initializeCellOn: 2).
	cells add: (NormalCell initializeCellOn: 3).
	cells add: (NormalCell initializeCellOn: 4).
	cells add: (NormalCell initializeCellOn: 5).
	cells add: (NormalCell initializeCellOn: 6).
	cells add: (NormalCell initializeCellOn: 7).
	cells add: (HyperGravityCell initializeCellOn: 8 withRequiredValue: 5).
	cells add: (NormalCell initializeCellOn: 9).
	cells add: (NormalCell initializeCellOn: 10).
	numberOfCells := 10.
	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          whichAre: cells
		          andAWormHoleBetweenCells: 9
		          and: 10.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 4.
	dices := OrderedCollection with: oneDice.
	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.
	ships := OrderedCollection with: aShip with: anotherShip.

	aNitroCard := NitroCard new.
	cards := OrderedCollection with: aNitroCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aNitroCard from: aShip to: anotherShip.
	aGame executeTurn.
	aGame executeTurn.

	self assert: (aGame positionOf: anotherShip) equals: 8
]

{ #category : 'tests' }
NitroCardTest >> testWhenAShipUsesANitroCardThenAnotherShipsFourthThrowIsNotIncreased [
"2"
	| ships aShip aBoard oneDice dices aBigDice bigDices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aNitroCard |
	numberOfCells := 20.
	someProbabilities := Dictionary new
		                     at: 1
		                     put:
			                     (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 18
		          and: 19.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 1.
	dices := OrderedCollection with: oneDice.
	aBigDice := AChargedDice withATotalNumberOfFacesOf: 20.
	bigDices := OrderedCollection with: aBigDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: bigDices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: bigDices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aNitroCard := NitroCard new.
	cards := OrderedCollection with: aNitroCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aNitroCard from: aShip to: anotherShip.
	8 timesRepeat: [ aGame executeTurn ].

	self assert: (aGame positionOf: anotherShip) equals: 14
]

{ #category : 'tests' }
NitroCardTest >> testWhenAShipUsesANitroCardThenAnotherShipsNextThrowIncreasesByThree [
"1"

	| ships aShip aBoard oneDice dices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck  aNitroCard |
	numberOfCells := 14.
	someProbabilities := Dictionary new
		                     at: 1
		                     put:
			                     (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 7
		          and: 9.
		
	oneDice := AChargedDice withATotalNumberOfFacesOf: 4.
	dices := OrderedCollection with: oneDice.
	
	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.
	
	ships := OrderedCollection with: aShip.
	ships add: anotherShip.
	
	aNitroCard := NitroCard new.
	cards := OrderedCollection with: aNitroCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships and: aDeck.
		
	aGame playCard: aNitroCard from: aShip to: anotherShip.
	
	aGame executeTurn.
	aGame executeTurn.

	self assert: (aGame positionOf: anotherShip) equals: 8.
	
]

{ #category : 'tests' }
NitroCardTest >> testWhenAShipUsesAReDoCardAfterANitroCardThenTheChosenShipsNextThrowIncreasesByThree [
"5"
	| ships aShip aBoard oneDice dices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aNitroCard aReDoCard |
	numberOfCells := 10.
	someProbabilities := Dictionary new
		                     at: 1
		                     put:
			                     (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 7
		          and: 9.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 4.
	dices := OrderedCollection with: oneDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aNitroCard := NitroCard new.
	aReDoCard := ReDoCard new.
	cards := OrderedCollection
		         with: aNitroCard
		         with: OverloadCard new
		         with: aReDoCard
		         with: OverloadCard new.
	aDeck := Deck with: cards shuffledBy: (AChargedRandom alwaysReturning: 1).

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aNitroCard from: aShip to: anotherShip.
	aGame playCard: aReDoCard from: anotherShip to: aShip.
	aGame executeTurn.

	self assert: (aGame positionOf: aShip) equals: 8
]

{ #category : 'tests' }
NitroCardTest >> testWhenAShipUsesCancellationCardOnANitroCardThenItIsInvalid [
"4"
	| aGame aBoard aShip anotherShip ships oneDice dices numberOfCells cells cards aDeck aNitroCard aCancellationCard |
	cells := OrderedCollection new.
	cells add: (NormalCell initializeCellOn: 1).
	cells add: (NormalCell initializeCellOn: 2).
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

	oneDice := AChargedDice withATotalNumberOfFacesOf: 4.
	dices := OrderedCollection with: oneDice.
	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Axiom' withAChargeBasedOn: dices.
	ships := OrderedCollection with: aShip with: anotherShip.

	aNitroCard := NitroCard new.
	aCancellationCard := CancellationCard new.
	cards := OrderedCollection
		         with: aNitroCard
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

	aGame playCard: aNitroCard from: aShip to: anotherShip.
	aCancellationCard selectedCard: aNitroCard.

	self
		should: [ aGame playCard: aCancellationCard from: anotherShip to: aShip ]
		raise: Error
		withMessageText: 'Only an active permanent card can be cancelled'
]

{ #category : 'tests' }
NitroCardTest >> testWhenAShipWithANitroSkipsATurnThenItsNextThreeThrowsAreStillIncreased [
"6"
	| ships aShip aBoard oneDice dices aBigDice bigDices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aNitroCard |
	numberOfCells := 20.
	someProbabilities := Dictionary new
		                     at: 1
		                     put:
			                     (NormalCell initializeCellOn: numberOfCells);
		                     yourself.
	aCellGenerator := CellGenerator basedOn: someProbabilities.

	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          generatedWith: aCellGenerator
		          andAWormHoleBetweenCells: 18
		          and: 19.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 1.
	dices := OrderedCollection with: oneDice.
	aBigDice := AChargedDice withATotalNumberOfFacesOf: 20.
	bigDices := OrderedCollection with: aBigDice.

	aShip := Ship named: 'Venture' withAChargeBasedOn: bigDices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: bigDices.

	ships := OrderedCollection with: aShip.
	ships add: anotherShip.

	aNitroCard := NitroCard new.
	cards := OrderedCollection with: aNitroCard.
	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aNitroCard from: aShip to: anotherShip.
	aGame skipTurnFor: anotherShip.
	7 timesRepeat: [ aGame executeTurn ].

	self assert: (aGame positionOf: anotherShip) equals: 13
]

{ #category : 'tests' }
NitroCardTest >> testWhenDeckIsEmptyThenADiscardedNitroCardCanBeDrawnAtACardSpawnerCell [
"3"
	| aGame aBoard aShip anotherShip ships oneDice dices numberOfCells cells cards aDeck aNitroCard |
	cells := OrderedCollection new.
	cells add: (NormalCell initializeCellOn: 1).
	cells add: (NormalCell initializeCellOn: 2).
	cells add: (NormalCell initializeCellOn: 3).
	cells add: (NormalCell initializeCellOn: 4).
	cells add: (CardSpawnerCell initializeCellOn: 5).
	cells add: (NormalCell initializeCellOn: 6).
	cells add: (NormalCell initializeCellOn: 7).
	cells add: (NormalCell initializeCellOn: 8).
	cells add: (NormalCell initializeCellOn: 9).
	cells add: (NormalCell initializeCellOn: 10).
	numberOfCells := 10.
	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          whichAre: cells
		          andAWormHoleBetweenCells: 9
		          and: 10.

	oneDice := AChargedDice withATotalNumberOfFacesOf: 4.
	dices := OrderedCollection with: oneDice.
	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Axiom' withAChargeBasedOn: dices.
	ships := OrderedCollection with: aShip with: anotherShip.

	aNitroCard := NitroCard new.
	cards := OrderedCollection
		         with: aNitroCard
		         with: OverloadCard new
		         with: OverloadCard new
		         with: OverloadCard new.
	aDeck := Deck with: cards shuffledBy: (AChargedRandom alwaysReturning: 1).

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: aNitroCard from: aShip to: aShip.
	aGame executeTurn.
	aGame executeTurn.

	self assert: ((aGame cardManagerOf: anotherShip) hasInHand: aNitroCard)
]
