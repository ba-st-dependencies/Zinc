Class {
	#name : 'ZnMultiValueDictionaryTest',
	#superclass : 'TestCase',
	#category : 'Zinc-Resource-Meta-Tests',
	#package : 'Zinc-Resource-Meta-Tests'
}

{ #category : 'tests' }
ZnMultiValueDictionaryTest >> testComparingDifferent [
	| one two |
	one := ZnMultiValueDictionary new.
	one at: 'foo' put: 1; at: 'bar' put: 2.
	self deny: one equals: ZnMultiValueDictionary new.
	self deny: one equals: nil.
	"different value"
	two := ZnMultiValueDictionary new.
	two at: 'foo' put: 1; at: 'bar' put: 3.
	self deny: one equals: two.
	self deny: two equals: one.
	"different key, also when its value is nil"
	two := ZnMultiValueDictionary new.
	two at: 'foo' put: 1; at: 'baz' put: nil.
	self deny: one equals: two.
	self deny: two equals: one.
	"missing key"
	two := ZnMultiValueDictionary new.
	two at: 'foo' put: 1.
	self deny: one equals: two.
	self deny: two equals: one
]

{ #category : 'tests' }
ZnMultiValueDictionaryTest >> testComparingIgnoresKeyOrder [
	| one two |
	one := ZnMultiValueDictionary new.
	one at: 'foo' add: 1; at: 'bar' add: 2; at: 'foo' add: 3.
	two := ZnMultiValueDictionary new.
	two at: 'bar' add: 2; at: 'foo' add: 1; at: 'foo' add: 3.
	self assert: one equals: one.
	self assert: one equals: two.
	self assert: two equals: one.
	self assert: one hash equals: two hash
]

{ #category : 'tests' }
ZnMultiValueDictionaryTest >> testComparingMultiValuesConsidersValueOrder [
	| one two |
	one := ZnMultiValueDictionary new.
	one at: 'foo' add: 1; at: 'foo' add: 2.
	two := ZnMultiValueDictionary new.
	two at: 'foo' add: 2; at: 'foo' add: 1.
	self deny: one equals: two.
	self deny: two equals: one
]

{ #category : 'testing' }
ZnMultiValueDictionaryTest >> testDynamicLimit [
	ZnMaximumNumberOfDictionaryEntries
		value: 10
		during: [
			| dictionary |
			dictionary := ZnMultiValueDictionary new.
			self assert: dictionary limit equals: 10.
			1 to: 10 do: [ :each | dictionary at: each put: each ].
			self
				should: [ dictionary at: 11 put: 11 ]
				raise: ZnTooManyDictionaryEntries ]
]

{ #category : 'testing' }
ZnMultiValueDictionaryTest >> testMultiValues [
	| dictionary values keys |
	dictionary := ZnMultiValueDictionary new.
	dictionary
		at: 'foo' add: 1;
		at: 'foo' add: 2.
	self assert: (dictionary at: 'foo') equals: #(1 2).
	self assert: dictionary keys asArray equals: #('foo').
	values := OrderedCollection new.
	keys := OrderedCollection new.
	dictionary
		keysAndValuesDo: [ :key :value |
			keys add: key.
			values add: value ].
	self assert: values equals: (OrderedCollection with: 1 with: 2).
	self assert: keys equals: (OrderedCollection with: 'foo' with: 'foo')
]

{ #category : 'tests' }
ZnMultiValueDictionaryTest >> testOrder [
	| keys dictionary index |
	keys := #(z a y b x c m n).
	dictionary := ZnMultiValueDictionary new.
	keys do: [ :each | dictionary at: each put: each ].
	index := 1.
	dictionary keysDo: [ :each |
		self assert: each equals: (keys at: index).
		index := index + 1 ]
]

{ #category : 'testing' }
ZnMultiValueDictionaryTest >> testTooManyEntries [
	| dictionary |
	dictionary := ZnMultiValueDictionary new.
	self
		should: [ 1 to: dictionary limit + 1 do: [ :each |
						dictionary at: each put: each ] ]
		raise: ZnTooManyDictionaryEntries
]
