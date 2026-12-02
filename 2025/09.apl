 day9

 i←⍎¨⊃⎕NGET'in/09.txt' 1
 pairs←∪,∘.(,⍥⊂)⍨i
⍝pairs←{↓⊖⍉{⍵[⍋⍵]}⍤1⊢⍉⍵}¨↑¨pairs
 sizes←{|×/1+∊-/⍵}¨pairs

 ⎕←⌈/∊sizes

 ⎕←⌈/sizes/⍨{~∨/∧/¨¯1=×/×⍵}¨i∘(∘.-)¨pairs
