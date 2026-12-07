Class {
	#name : 'NitroCardTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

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
