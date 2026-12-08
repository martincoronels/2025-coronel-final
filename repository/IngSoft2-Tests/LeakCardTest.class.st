Class {
	#name : 'LeakCardTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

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
