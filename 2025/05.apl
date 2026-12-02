 day5

'foldl'⎕CY'dfns'

 ⎕PP←20
 i←{⍵⊆⍨∊0∘≠⍴¨⍵}⊃⎕NGET'in/05.txt' 1

 r←{↑(↓⍵)[⍋⍵]}⍎¨↑(('-'∘≠)⊆⊢)¨⊃i
 v←⍎¨⊃⌽i
 l←⊃↓⍉r
 h←⊃⌽↓⍉r

 ⎕←+/∨⌿(h∘.≥v)∧(l∘.≤v)

 f←{
     a b ← ⊃⍺
     c d ← ⍵
     1≥c-b: ⊂a (b⌈d)
     ⋄⊂(¯1+a+c-b) d
 }

⎕←1+-/⌽⊃(⊂⊃↓r) f foldl 1↓↓r
