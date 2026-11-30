Class {
	#name : 'SwitchBoardTest',
	#superclass : 'TestCase',
	#category : 'AdventOfCode2015-day7-Tests',
	#package : 'AdventOfCode2015',
	#tag : 'day7-Tests'
}

{ #category : 'tests' }
SwitchBoardTest >> testSwitchBoardSignalAssignment [

	| sb |
	
	sb := SwitchBoard readFromStream: '123 -> a' readStream.
	
	self assert: (sb wire: 'a') signal equals: 123.
]

{ #category : 'tests' }
SwitchBoardTest >> testSwitchBoardWireAssignment [

	| sb |
	
	sb := SwitchBoard readFromStream: ('a -> y' , String cr , '123 -> a') readStream.
	
	self assert: (sb wire: 'a') signal equals: 123.
	self assert: (sb wire: 'y') signal equals: 123.
]
