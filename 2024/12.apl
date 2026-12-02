 main

 i←↑⊃⎕NGET'day12/input.txt' 1
 l←⊃⍴i
 indices←,∘.,⍨⍳l

 isInField←(∧/l∘≥∧1∘≤)
 dir←(1 0)(0 1)(¯1 0)(0 ¯1)
 allEdges ← ∪{⍵[⍋⍵]}¨,↑{indices,⍥⊂¨⍵}¨↓⍉↑(dir)∘+¨⊂¨indices

 findNewPatch←{
     startingPoint←⍵
     crop←i[startingPoint]
     ∨/startingPoint≡¨visited:⍬
     visited⊢←visited,startingPoint
     nextPoints←dir+startingPoint
     nextPoints←nextPoints/⍨isInField¨nextPoints
     nextPoints←nextPoints/⍨crop=i[nextPoints]
     nextPoints←nextPoints~visited
     0=⍴nextPoints:⍬
     ∇¨⊂¨nextPoints
 }

 visited←⍬
 allPatches←⍬

 findAllPatches←{
     indices←⍵
     0=⍴indices:allPatches
     visited⊢←⍬
     startingPoint←⊂⊃indices
     o←findNewPatch startingPoint
     indicesLeft←indices~visited
     allPatches⊢←allPatches,⊂visited
     findAllPatches indicesLeft
 }

 patches ← findAllPatches indices

 findPerimeterLen←{
     indices←⍵
     patchEdges ← {⍵[⍋⍵]}¨,↑{indices,⍥⊂¨⍵}¨↓⍉↑(dir)∘+¨⊂¨indices
     ⍝patchEdges
    o←,↑{⍸⍵∘≡¨allEdges}¨patchEdges
    (⍴⍵)×+/{1=+/⍵=o}¨o
 }

+/findPerimeterLen¨patches

⍝o←findNewPatch ⊂2 1
