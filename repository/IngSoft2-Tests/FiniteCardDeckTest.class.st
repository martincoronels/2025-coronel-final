Class {
	#name : 'FiniteCardDeckTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
FiniteCardDeckTest >> testWhenADeckIsGeneratedThenTheCardOfAShipIsNotInTheHandOfAnotherShip [
"9"
	| aGame aBoard aShip anotherShip ships oneDice dices numberOfCells cells someProbabilities aCardGenerator aDeck aCard |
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

	someProbabilities := Dictionary new
		                     at: 1 put: OverloadCard new;
		                     yourself.
	aCardGenerator := ProbabilisticGenerator basedOn: someProbabilities.
	aDeck := Deck withATotalNumberOfCardsOf: 4 generatedWith: aCardGenerator.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aCard := (aGame cardManagerOf: aShip) cardsInHand first.

	self deny: ((aGame cardManagerOf: anotherShip) hasInHand: aCard)
]

{ #category : 'tests' }
FiniteCardDeckTest >> testWhenADeckIsGeneratedWithFiveCardsThenOnlyFiveCardsCanBeDrawn [
"6"
	| aGame aBoard aShip anotherShip ships oneDice dices numberOfCells cells someProbabilities aCardGenerator aDeck |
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
	ships := OrderedCollection with: aShip with: anotherShip.

	someProbabilities := Dictionary new
		                     at: 1 put: OverloadCard new;
		                     yourself.
	aCardGenerator := ProbabilisticGenerator basedOn: someProbabilities.
	aDeck := Deck withATotalNumberOfCardsOf: 5 generatedWith: aCardGenerator.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame executeTurn.
	aGame executeTurn.

	self assert: (aGame shipCardsInHand: aShip) equals: 3.
	self assert: (aGame shipCardsInHand: anotherShip) equals: 2.
]

{ #category : 'tests' }
FiniteCardDeckTest >> testWhenAGameStartsWithAFiniteDeckThenShipDoesntGetAnotherCard [
"1"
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
FiniteCardDeckTest >> testWhenDeckIsEmptyThenACancelledOverloadCardCanBeDrawnAtACardSpawnerCell [
"3"
	| aGame aBoard aShip anotherShip ships oneDice dices numberOfCells cells cards aDeck anOverloadCard aCancellationCard |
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
	ships := OrderedCollection with: aShip with: anotherShip.

	anOverloadCard := OverloadCard new.
	aCancellationCard := CancellationCard new.
	cards := OrderedCollection
		         with: anOverloadCard
		         with: OverloadCard new
		         with: aCancellationCard
		         with: CancellationCard new.
	aDeck := Deck with: cards shuffledBy: (AChargedRandom alwaysReturning: 1).

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: anOverloadCard from: aShip to: anotherShip.
	aCancellationCard selectedCard: anOverloadCard.
	aGame playCard: aCancellationCard from: anotherShip to: aShip.
	aGame executeTurn.
	
	self assert: (aGame shipCardsInHand: aShip ) equals: 2.
	self assert: ((aGame cardManagerOf: aShip) hasInHand: anOverloadCard).
	
]

{ #category : 'tests' }
FiniteCardDeckTest >> testWhenDeckIsEmptyThenADiscardedCancellationCardCanBeDrawnAtACardSpawnerCell [
"4"
	| aGame aBoard aShip anotherShip ships oneDice dices numberOfCells cells cards aDeck anOverloadCard aCancellationCard |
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
	ships := OrderedCollection with: aShip with: anotherShip.

	anOverloadCard := OverloadCard new.
	aCancellationCard := CancellationCard new.
	cards := OrderedCollection
		         with: anOverloadCard
		         with: aCancellationCard
		         with: OverloadCard new
		         with: OverloadCard new.
	aDeck := Deck with: cards shuffledBy: (AChargedRandom alwaysReturning: 1).

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: anOverloadCard from: aShip to: anotherShip.
	aCancellationCard selectedCard: anOverloadCard.
	aGame playCard: aCancellationCard from: aShip to: anotherShip.
	aGame executeTurn.
	aGame executeTurn.
	
	self assert: ((aGame cardManagerOf: anotherShip) hasInHand: aCancellationCard).
	self assert: (aGame shipCardsInHand: anotherShip ) equals: 3.
	
]

{ #category : 'tests' }
FiniteCardDeckTest >> testWhenDeckIsEmptyThenADiscardedReDoCardCanBeDrawnAtACardSpawnerCell [
"5"
	| aGame aBoard aShip anotherShip ships oneDice dices numberOfCells cells cards aDeck anOverloadCard aRepeatCard aReDoCard |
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
	ships := OrderedCollection with: aShip with: anotherShip.

	anOverloadCard := OverloadCard new.
	aRepeatCard := RepeatCard new.
	aReDoCard := ReDoCard new.
	cards := OrderedCollection
		         with: anOverloadCard
		         with: OverloadCard new
		         with: aRepeatCard
		         with: aReDoCard.
	aDeck := Deck with: cards shuffledBy: (AChargedRandom alwaysReturning: 1).

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aGame playCard: anOverloadCard from: aShip to: aShip.
	aGame executeTurn.
	aGame playCard: aRepeatCard from: anotherShip to: aShip.
	aGame playCard: aReDoCard from: anotherShip to: aShip.
	aGame executeTurn.
	aGame executeTurn.

	self assert: ((aGame cardManagerOf: aShip) hasInHand: aReDoCard)
]

{ #category : 'tests' }
FiniteCardDeckTest >> testWhenDeckIsEmptyThenADiscardedRepeatCardCanBeDrawnAtACardSpawnerCell [
"2"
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

{ #category : 'tests' }
FiniteCardDeckTest >> testWhenTheDeckDealsThenItGivesTheCardChosenAtRandom [
"11"
	| aGame aBoard aShip anotherShip ships oneDice dices numberOfCells cells cards aDeck aRepeatCard |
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
	ships := OrderedCollection with: aShip with: anotherShip.

	aRepeatCard := RepeatCard new.
	cards := OrderedCollection
		         with: OverloadCard new
		         with: OverloadCard new
		         with: aRepeatCard
		         with: OverloadCard new
		         with: OverloadCard new.
	aDeck := Deck with: cards shuffledBy: (AChargedRandom alwaysReturning: 2).

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	self assert: ((aGame cardManagerOf: aShip) hasInHand: aRepeatCard)
]

{ #category : 'tests' }
FiniteCardDeckTest >> testWhenTheDiscardPileRefillsTheDeckThenItsCardsCannotBeDrawnTwice [
"10"
	| aGame aBoard aShip anotherShip ships oneDice dices numberOfCells cells cards aDeck aNitroCard |
	cells := OrderedCollection new.
	cells add: (NormalCell initializeCellOn: 1).
	cells add: (NormalCell initializeCellOn: 2).
	cells add: (NormalCell initializeCellOn: 3).
	cells add: (NormalCell initializeCellOn: 4).
	cells add: (CardSpawnerCell initializeCellOn: 5).
	cells add: (NormalCell initializeCellOn: 6).
	cells add: (NormalCell initializeCellOn: 7).
	cells add: (CardSpawnerCell initializeCellOn: 8).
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

	self deny: ((aGame cardManagerOf: anotherShip) hasInHand: aNitroCard)
]

{ #category : 'tests' }
FiniteCardDeckTest >> testWhenTheRandomValueFallsInTheAccelerationRangeThenTheDeckHasAccelerationCards [
"7"
	| aGame aBoard aShip anotherShip ships oneDice dices numberOfCells cells someProbabilities aCardGenerator aDeck aCard |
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

	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Axiom' withAChargeBasedOn: dices.
	ships := OrderedCollection with: aShip with: anotherShip.

	someProbabilities := Dictionary new
		                     at: 0.25 put: OverloadCard new;
		                     at: 0.5 put: AccelerationCard new;
		                     at: 1 put: AllianceCard new;
		                     yourself.
	aCardGenerator := ProbabilisticGenerator
		                  basedOn: someProbabilities
		                  drawnBy: (AChargedRandom alwaysReturning: 0.30).
	aDeck := Deck withATotalNumberOfCardsOf: 4 generatedWith: aCardGenerator.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aCard := (aGame cardManagerOf: aShip) cardsInHand first.
	aGame playCard: aCard from: aShip to: anotherShip.
	aGame executeTurn.

	self assert: (aGame positionOf: aShip) equals: 5.
]

{ #category : 'tests' }
FiniteCardDeckTest >> testWhenTheRandomValueIsExactlyOnALimitThenTheDeckHasTheNextCard [
"8"
	| aGame aBoard aShip anotherShip ships oneDice dices numberOfCells cells someProbabilities aCardGenerator aDeck aCard |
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

	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Axiom' withAChargeBasedOn: dices.
	ships := OrderedCollection with: aShip with: anotherShip.

	someProbabilities := Dictionary new
		                     at: 0.25 put: OverloadCard new;
		                     at: 0.5 put: AccelerationCard new;
		                     at: 1 put: AllianceCard new;
		                     yourself.
	aCardGenerator := ProbabilisticGenerator
		                  basedOn: someProbabilities
		                  drawnBy: (AChargedRandom alwaysReturning: 0.25).
	aDeck := Deck withATotalNumberOfCardsOf: 4 generatedWith: aCardGenerator.

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships
		         and: aDeck.

	aCard := (aGame cardManagerOf: aShip) cardsInHand first.
	aGame playCard: aCard from: aShip to: anotherShip.
	aGame executeTurn.

	self assert: (aGame positionOf: aShip) equals: 5.
]
