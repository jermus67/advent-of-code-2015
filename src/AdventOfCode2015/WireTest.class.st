Class {
	#name : 'WireTest',
	#superclass : 'TestCase',
	#category : 'AdventOfCode2015-day7Tests',
	#package : 'AdventOfCode2015',
	#tag : 'day7Tests'
}

{ #category : 'tests' }
WireTest >> testCreateWireFromSignal [

	| wire |
	
	wire := Wire withSignal: 123.
	
	self assert: wire signal equals: 123
]
