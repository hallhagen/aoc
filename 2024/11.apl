 main

 ⎕IO←0
 ⎕PP←20

 i←⍎¨' '(≠⊆⊢)⊃⊃⎕NGET'day11/input.txt' 1
 l←1000

 transformNumber←{
     ⍵=0:,1
     2|n←⌊10⍟⍵:(⌊⍵÷10*(n+1)÷2)(⍵|⍨10*(n+1)÷2)
     ,⍵×2024
 }

 hashMap←(⊆1),⍨⍪0,⍨¨⍳5


 getNumFromHashmap←{
     0=⊃⌽⍵:1
     numInHashMap←∧/¨hashMap[;0]=⊂⍵
     ∨/numInHashMap:hashMap[⍸numInHashMap;1]
     newnums←transformNumber⊃⍵
     nextStates←newnums,¨1-⍨⊃⌽⍵
     newVal←⊃+/getNumFromHashmap¨nextStates
     state←⊂⍵
     hashMap⊢←hashMap⍪state,newVal
     newVal
 }

 ⎕←⊃+/getNumFromHashmap¨i,¨25
 ⎕←⊃+/getNumFromHashmap¨i,¨75
