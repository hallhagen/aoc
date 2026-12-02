 main

⍝1
read←{'|'∘(≠⊆⊢)¨⊃⎕NGET ⍵ 1}
 t←read'day5/test.txt'
 i←read'day5/input.txt'
part ← {⍎¨↑⊃⍵⊆⍨,↑⍺∘=⍴¨⍵}
 p ← ↓2 part i
 o ← , 1 part i
 r ← 2{⍺,⍵}/¨o
c ← o/⍨∧/¨{p∊⍨⍵}¨r

⎕ ← +/{⍵[⌈2÷⍨⍴⍵]}¨c

⍝2
f ← o/⍨~∧/¨{p∊⍨⍵}¨r
quicksort ← {1≥≢⍵:⍵ ⋄ 0((∇⍵⌿⍨>)⍪(⍵⌿⍨=)⍪∘∇⍵⌿⍨<)⍵(⍺⍺-⍺⍺⍨)⍤¯1 99⊢⍵⌷⍨⊂?≢⍵}
s ← {p∊⍨e←⊂⍺ ⍵: -1 ⋄ 1} quicksort¨ f

⎕ ← +/{⍵[⌈2÷⍨⍴⍵]}¨s
