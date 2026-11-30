Class {
	#name : 'Wire',
	#superclass : 'Object',
	#instVars : [
		'input',
		'outputs',
		'signal',
		'id'
	],
	#classInstVars : [
		'signal',
		'input',
		'outputs'
	],
	#category : 'AdventOfCode2015-day7',
	#package : 'AdventOfCode2015',
	#tag : 'day7'
}

{ #category : 'initialization' }
Wire class >> withSignal: aSignal [

	| wire |
	wire := self new
		signal: aSignal;
		yourself.

	^ wire
]

{ #category : 'adding' }
Wire >> addOutput: output [

	outputs add: output.
]

{ #category : 'checking' }
Wire >> hasSignal [

	^ signal isNotNil
]

{ #category : 'accessing' }
Wire >> id [

	^ id
]

{ #category : 'accessing' }
Wire >> id: anId [

	id := anId
]

{ #category : 'initialization' }
Wire >> initialize [ 

	super initialize.
	
	outputs := OrderedCollection new.
]

{ #category : 'accessing' }
Wire >> signal [

	^ signal
]

{ #category : 'accessing' }
Wire >> signal: aSignal [

	signal := aSignal.
	
	outputs do: [ :output | output signal: signal ].
	
]
