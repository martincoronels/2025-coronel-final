Class {
	#name : 'CancellationCardTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
CancellationCardTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [ 

	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [:error | self assert: (error messageText ) equals: errorMessage]
]

{ #category : 'tests' }
CancellationCardTest >> testWhenACancellationCardIsUsedThenItsEliminatedFromTheHand [

	| ships aShip aBoard oneDice dices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck  anAccelerationCard anCancellationCard anotherShipsCardsBeforePlay |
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
		
	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	
	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.
	
	ships := OrderedCollection with: aShip.
	ships add: anotherShip.
	
	anAccelerationCard := AccelerationCard new.
	anCancellationCard := CancellationCard new.

	cards := OrderedCollection with: anAccelerationCard with: anCancellationCard.

	aDeck := AChargedDeck cards: cards withNShips: (ships size) .
	"self assert: (aDeck cards isEmpty) not."

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships and: aDeck.
		
	aGame playCard: anAccelerationCard from: aShip to: anotherShip.

	anotherShipsCardsBeforePlay := (aGame shipCardsInHand: anotherShip ).
	anCancellationCard selectedCard: anAccelerationCard.		
	aGame playCard: anCancellationCard from: anotherShip to: aShip.

	self assert: (aGame shipCardsInHand: anotherShip ) equals: (anotherShipsCardsBeforePlay - 1).
]

{ #category : 'tests' }
CancellationCardTest >> testWhenAReDoCardRepeatsACancellationOfACardNoLongerActiveThenItIsInvalid [

	| aGame aBoard aShip anotherShip ships oneDice dices numberOfCells cells cards aDeck anOverloadCard aReDoCard aCancellationCard |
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

	anOverloadCard := OverloadCard new.
	aReDoCard := ReDoCard new.
	aCancellationCard := CancellationCard new.
	cards := OrderedCollection
		         with: anOverloadCard
		         with: aReDoCard
		         with: aCancellationCard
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
	aGame playCard: aCancellationCard from: anotherShip to: aShip.

	self
		should: [ aGame playCard: aReDoCard from: aShip to: anotherShip ]
		raise: Error
		withMessageText: 'Only an active permanent card can be cancelled'
]

{ #category : 'tests' }
CancellationCardTest >> testWhenAShipUsesCancellationCardOnAAcelerationCardThenTheEffectDisappears [

	| ships aShip aBoard oneDice dices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck  anAccelerationCard anCancellationCard |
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
		
	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	
	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.
	
	ships := OrderedCollection with: aShip.
	ships add: anotherShip.
	
	anAccelerationCard := AccelerationCard new.
	anCancellationCard := CancellationCard new.

	cards := OrderedCollection with: anAccelerationCard with: anCancellationCard.

	aDeck := AChargedDeck cards: cards withNShips: (ships size) .
	"self assert: (aDeck cards isEmpty) not."

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships and: aDeck.
	
	aGame playCard: anAccelerationCard from: aShip to: anotherShip.
	anCancellationCard selectedCard: anAccelerationCard.
	aGame playCard: anCancellationCard from: anotherShip to: aShip.
	aGame executeTurn.
	aGame executeTurn.

	self assert: (aGame positionOf: aShip) equals: 4.
	self assert: (aGame positionOf: anotherShip) equals: 4.
]

{ #category : 'tests' }
CancellationCardTest >> testWhenAShipUsesCancellationCardOnAAcelerationCardThenTheEffectDisappearsOnlyOnce [

	| ships aShip aBoard oneDice dices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck  anAccelerationCard anCancellationCard anotherAccelerationCard |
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
		
	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	
	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.
	
	ships := OrderedCollection with: aShip.
	ships add: anotherShip.
	
	anAccelerationCard := AccelerationCard new.
	anotherAccelerationCard := AccelerationCard new.
	anCancellationCard := CancellationCard new.

	cards := OrderedCollection with: anAccelerationCard with: anotherAccelerationCard with: anCancellationCard.

	aDeck := AChargedDeck cards: cards withNShips: (ships size) .
	"self assert: (aDeck cards isEmpty) not."

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships and: aDeck.
		
	aGame playCard: anAccelerationCard from: aShip to: anotherShip.
	aGame playCard: anotherAccelerationCard from: aShip to: anotherShip.
	anCancellationCard selectedCard: anAccelerationCard.
	aGame playCard: anCancellationCard from: anotherShip to: aShip.
	
	aGame executeTurn.
	aGame executeTurn.

	self assert: (aGame positionOf: aShip) equals: 5.
	self assert: (aGame positionOf: anotherShip) equals: 5.
]

{ #category : 'tests' }
CancellationCardTest >> testWhenAShipUsesCancellationCardOnAAllyCardThenTheEffectDisappears [

	| ships aShip aBoard oneDice dices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aCancellationCard anAlliancenCard |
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
		
	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	
	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.
	
	ships := OrderedCollection with: aShip.
	ships add: anotherShip.
	
	anAlliancenCard := AllianceCard new.
	aCancellationCard := CancellationCard new.
	cards := OrderedCollection withAll: {
		anAlliancenCard.
		aCancellationCard.
	}.
	aDeck := AChargedDeck cards: cards withNShips: (ships size).

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships and: aDeck.
		
	aGame playCard: anAlliancenCard from: aShip to: anotherShip .
	aGame executeTurn.

	self assert: (aGame isAnAlly: aShip of: anotherShip).

	aCancellationCard selectedCard: anAlliancenCard.
	aGame playCard: aCancellationCard from: anotherShip to: aShip.
	aGame executeTurn.
	aGame executeTurn.

	self deny: (aGame isAnAlly: aShip of: anotherShip).
]

{ #category : 'tests' }
CancellationCardTest >> testWhenAShipUsesCancellationCardOnAAllyCardThenTheEffectDisappearsOnlyOnThatAlliance [

	| ships aShip aBoard oneDice dices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck aCancellationCard anAllianceCard oneMoreShip anotherAllianceCard |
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
		
	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	
	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.
	oneMoreShip := Ship named: 'The Batwing' withAChargeBasedOn: dices.
	
	ships := OrderedCollection with: aShip.
	ships add: anotherShip.
	ships add: oneMoreShip.
	
	anAllianceCard := AllianceCard new.
	anotherAllianceCard := AllianceCard new.
	aCancellationCard := CancellationCard new.
	cards := OrderedCollection withAll: {
		anAllianceCard.
		anotherAllianceCard.
		aCancellationCard.
	}.
	aDeck := AChargedDeck cards: cards withNShips: (ships size).

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships and: aDeck.
		
	aGame playCard: anAllianceCard from: aShip to: anotherShip.
	aGame playCard: anotherAllianceCard from: aShip to: oneMoreShip.
	aGame executeTurn.

	self assert: (aGame isAnAlly: aShip of: anotherShip).
	self assert: (aGame isAnAlly: aShip of: oneMoreShip).

	aCancellationCard selectedCard: anAllianceCard.
	aGame playCard: aCancellationCard from: anotherShip to: aShip.
	aGame executeTurn.
	aGame executeTurn.

	self deny: (aGame isAnAlly: aShip of: anotherShip).
	self assert: (aGame isAnAlly: aShip of: oneMoreShip).
]

{ #category : 'tests' }
CancellationCardTest >> testWhenAShipUsesCancellationCardOnAOneOverloadCardButTwoWereUsedThenTheEffectDisappearsOnlyOnce [

	| ships aShip aBoard oneDice dices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck anOverloadCard aCancellationCard anotherOverloadCard |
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
	
	anOverloadCard := OverloadCard new.
	anotherOverloadCard := OverloadCard new.
	aCancellationCard := CancellationCard new.
	cards := OrderedCollection with: anOverloadCard with: anotherOverloadCard with: aCancellationCard.
	aDeck := AChargedDeck cards: cards withNShips: (ships size) .

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships and: aDeck.
		
	aGame playCard: anOverloadCard from: aShip to: anotherShip.
	aGame playCard: anotherOverloadCard from: aShip to: anotherShip.
	aCancellationCard selectedCard: anOverloadCard.
	aGame playCard: aCancellationCard from: anotherShip to: aShip.

	aGame executeTurn.
	aGame executeTurn.

	self assert: (aGame positionOf: aShip) equals: 5.
	self assert: (aGame positionOf: anotherShip) equals: 3.
]

{ #category : 'tests' }
CancellationCardTest >> testWhenAShipUsesCancellationCardOnAOverloadCardNotPlayedThenItIsInvalid [

	| ships aShip aBoard oneDice dices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck anOverloadCard aCancellationCard |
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
		
	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	
	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.
	
	ships := OrderedCollection with: aShip.
	ships add: anotherShip.
	
	anOverloadCard := OverloadCard new.
	aCancellationCard := CancellationCard new.
	cards := OrderedCollection with: anOverloadCard with: aCancellationCard.
	aDeck := AChargedDeck cards: cards withNShips: (ships size) .

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships and: aDeck.

	aCancellationCard selectedCard: anOverloadCard.

	self
		should: [ aGame playCard: aCancellationCard from: anotherShip to: aShip ]
		raise: Error
		withMessageText: 'Only an active permanent card can be cancelled'.
	self assert: ((aGame cardManagerOf: anotherShip) hasInHand: aCancellationCard)
]

{ #category : 'tests' }
CancellationCardTest >> testWhenAShipUsesCancellationCardOnAOverloadCardThenTheEffectDisappears [

	| ships aShip aBoard oneDice dices aGame anotherShip numberOfCells someProbabilities aCellGenerator cards aDeck anOverloadCard aCancellationCard |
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
		
	oneDice := AChargedDice withATotalNumberOfFacesOf: 3.
	dices := OrderedCollection with: oneDice.
	
	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Zorgons Ship' withAChargeBasedOn: dices.
	
	ships := OrderedCollection with: aShip.
	ships add: anotherShip.
	
	anOverloadCard := OverloadCard new.
	aCancellationCard := CancellationCard new.
	cards := OrderedCollection with: anOverloadCard with: aCancellationCard.
	aDeck := AChargedDeck cards: cards withNShips: (ships size).

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships and: aDeck.
		
	aGame playCard: anOverloadCard from: aShip to: anotherShip.
	aCancellationCard selectedCard: anOverloadCard.
	aGame playCard: aCancellationCard from: anotherShip to: aShip.
	
	aGame executeTurn.
	aGame executeTurn.

	self assert: (aGame positionOf: aShip) equals: 4.
	self assert: (aGame positionOf: anotherShip) equals: 4.
]

{ #category : 'tests' }
CancellationCardTest >> testWhenAShipUsesCancellationCardOnARepeatCardThenItIsInvalid [

	| aGame aBoard aShip ships oneDice dices anotherShip numberOfCells cells aRepeatCard cards aDeck aCancellationCard |
	
	cells := OrderedCollection new.
	cells add: (NormalCell initializeCellOn: 1).
	cells add: (NormalCell initializeCellOn: 2).
	cells add: (NormalCell initializeCellOn: 3).
	cells add: (NormalCell initializeCellOn: 4).
	cells add: (MoonWalkCell initializeCellOn: 5 withRequiredValue: 1).
	cells add: (NormalCell initializeCellOn: 6).
	cells add: (NormalCell initializeCellOn: 7).
	
	numberOfCells := 7.
	aBoard := Board
		          withATotalNumberOfCellsOf: numberOfCells
		          whichAre: cells
		          andAWormHoleBetweenCells: 6
		          and: 7.
	
	oneDice := AChargedDice withATotalNumberOfFacesOf: 2.
	dices := OrderedCollection with: oneDice.
	
	aShip := Ship named: 'Venture' withAChargeBasedOn: dices.
	anotherShip := Ship named: 'Sulaco' withAChargeBasedOn: dices.
	
	ships := OrderedCollection new.
	ships add: aShip.
	ships add: anotherShip.

	aRepeatCard := RepeatCard new.
	aCancellationCard := CancellationCard new.
	cards := OrderedCollection with: aRepeatCard with: aCancellationCard.
	aDeck := AChargedDeck cards: cards withNShips: (ships size).

	aGame := SpaceShipGame
		         completedAtLap: 1
		         with: aBoard
		         and: dices
		         and: ships and: aDeck.

	aGame executeTurn.
	aGame skipTurnFor: aShip.
	aGame executeTurn.
	aGame skipTurnFor: anotherShip.
	aGame executeTurn.
	
	aGame playCard: aRepeatCard from: aShip to: anotherShip.
	aCancellationCard selectedCard: aRepeatCard.

	self
		should: [ aGame playCard: aCancellationCard from: anotherShip to: aShip ]
		raise: Error
		withMessageText: 'Only an active permanent card can be cancelled'
]
