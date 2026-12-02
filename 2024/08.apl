 main

 i←↑⊃⎕NGET'day8/input.txt' 1
 names←1↓∪,i
 l←⊃⍴i

 isOutField←(∨/l∘<∨1∘>)

locations←⍸¨i∘=¨names

 findLocationPairs←{
     pairs←∪,∘.(,⍥⊂)⍨⍵
     pairs/⍨≢/¨pairs
 }

 test←findLocationPairs⊃locations

 findAntinodesOfPair←{
     delta←-/⍵

     ⍝task1
     nodes←(⍵-delta),(⍵+delta)
     nodes~⍵

     ⍝task2
     ⍝intersect ← 1↓⍵
     ⍝deltas ← delta × ⍳l
     ⍝lotsOfNodes ← ⍵,(intersect-deltas),(intersect+deltas)
     ⍝inField ← ~isOutField ¨ lotsOfNodes
     ⍝∪inField / lotsOfNodes
 }

 findAntinodesOfLocations←{
     pairs←,findLocationPairs ⍵
     ⊃∪,/findAntinodesOfPair¨pairs
 }

 findAllAntinodesOfLocations←{
     ∪⊃,/findAntinodesOfLocations¨⍵
 }

 ⍝1
 ⎕←+/~isOutField¨findAllAntinodesOfLocations locations
