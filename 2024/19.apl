 main


 i←⊃⎕NGET'day19/input.txt' 1
 towels ← ', '((~∊)⊆⊣)⍨⊃i
 towelsLens ← ⍴¨towels
 banners ← 2↓i

 relevantTowels ← towels∘{⍺/⍨∨/¨⍵∘(⍷⍨)¨⍺}¨banners

 sol ← {
    0=⍴⍵: 1
    exists ← ⍵∘(⍷⍨)¨⍺
    startsWith ← ⊃¨exists
    0=∨/startsWith:0
    whichTowels ← ∨/¨exists
    0=∨/whichTowels: 0
    newRelevantTowels ← whichTowels / ⍺
    lensToReduceWith ← startsWith/⍴¨⍺
    +/newRelevantTowels∘∇¨⍵∘{⍵↓⍺}¨lensToReduceWith
 }

 o←(1↑relevantTowels) sol¨(1↑banners)
 ⎕←+/×o
