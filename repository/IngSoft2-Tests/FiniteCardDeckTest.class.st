Class {
	#name : 'FiniteCardDeckTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
FiniteCardDeckTest >> testWhenAGameStartsWithAFiniteDeckThenShipDoesntGetAnotherCard [

	| aGame aBoard aShip ships oneDice dices numberOfCells cells cards aDeck anotherShip |
	cells := OrderedCollection new.
	cells add: (NormalCell initializeCellOn: 1).
	cells add: (NormalCell initializeCellOn: 2).
	cells add: (NormalCell initializeCellOn: 3).
	cells add: (NormalCell initializeCellOn: 4).
	cells add: (CardSpawnerCell initializeCellOn: 5).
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
	ships := OrderedCollection with: aShip with:anotherShip .

	cards := OrderedCollection
    with: OverloadCard new
    with: OverloadCard new
    with: OverloadCard new
    with: OverloadCard new.

	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships and: aDeck.

	aGame executeTurn.
	
	self assert: (aGame positionOf: aShip) equals: 5.
	self assert: (aGame shipCardsInHand: aShip) equals: 2.

]

{ #category : 'tests' }
FiniteCardDeckTest >> testWhenDeckIsEmptyThenADiscardedCardCanBeDrawnAtACardSpawnerCell [

	| aGame aBoard aShip ships oneDice dices numberOfCells cells cards aDeck anotherShip aRepeatCard|
	cells := OrderedCollection new.
	cells add: (NormalCell initializeCellOn: 1).
	cells add: (NormalCell initializeCellOn: 2).
	cells add: (NormalCell initializeCellOn: 3).
	cells add: (NormalCell initializeCellOn: 4).
	cells add: (CardSpawnerCell initializeCellOn: 5).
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
	ships := OrderedCollection with: aShip with:anotherShip.

	cards := OrderedCollection
    with: RepeatCard new
    with: RepeatCard new
    with: RepeatCard new
    with: RepeatCard new.

	aDeck := Deck with: cards.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships and: aDeck.
		
	aRepeatCard := (aGame cardManagerOf: aShip) cardsInHand first.

	aGame executeTurn.
	aGame playCard: aRepeatCard from: aShip to: anotherShip.
	aGame executeTurn.
	
	self assert: (aGame shipCardsInHand: aShip) equals: 1.
	self assert: (aGame shipCardsInHand: anotherShip ) equals: 3.

]
