Class {
	#name : 'SwitchBoard',
	#superclass : 'Object',
	#instVars : [
		'wires'
	],
	#category : 'AdventOfCode2015-day7',
	#package : 'AdventOfCode2015',
	#tag : 'day7'
}

{ #category : 'initialization' }
SwitchBoard class >> readFromStream: aStream [
	
	^ self new
		readFromStream: aStream;
		yourself.
]

{ #category : 'initialization' }
SwitchBoard >> readFromAssignment: tokens [

	| value |
	
	value := tokens first.
	
	value isAllDigits
		ifTrue: [ self readFromValueAssignment: tokens ]
		ifFalse: [ self readFromWireAssignment: tokens ]
]

{ #category : 'initialization' }
SwitchBoard >> readFromLine: line [

	| tokens |
	
	tokens := line substrings.
	
	tokens size = 3 ifTrue: [ self readFromAssignment: tokens ]
	

]

{ #category : 'initialization' }
SwitchBoard >> readFromStream: aStream [

	wires := Dictionary new.
	
	[ aStream atEnd ] whileFalse: [ 
		| line |
		line := aStream nextLine.
		self readFromLine: line.
		]

]

{ #category : 'initialization' }
SwitchBoard >> readFromValueAssignment: tokens [

	| signal wireId wire |
	
	signal := tokens first asNumber.
	wireId := tokens last.
	
	wire := wires at: wireId ifAbsent: [ Wire new id: wireId; yourself ].
	wire signal: signal.
	
	wires at: wireId put: wire
]

{ #category : 'initialization' }
SwitchBoard >> readFromWireAssignment: tokens [

	| src dst srcWire dstWire |
	
	src := tokens first.
	srcWire := wires at: src ifAbsent: [ Wire new id: src; yourself ].
	
	dst := tokens last.
	dstWire := wires at: dst ifAbsent: [ Wire new id: dst; yourself ].
	
	srcWire addOutput: dstWire.
	srcWire hasSignal ifTrue: [ dstWire signal: srcWire signal ].
	
	wires at: src put: srcWire.
	wires at: dst put: dstWire.
]

{ #category : 'accessing' }
SwitchBoard >> wire: aWire [

	^ wires at: aWire
]
