 main

 i←⍎¨⊃⎕NGET'day2\input.txt' 1
 com←{↑(⍳⍴⍵)∘.{,/((⍺-1)∘↑(,⍥⊂)⍺∘↓)⍵}⊂⍵}
 inc←{∧/¨2</¨⍵}
 dec←{∧/¨2>/¨⍵}
 lim←{∧/¨4∘>¨|¨2-/¨⍵}
 saf←{(lim ⍵)∧(inc ⍵)∨(dec ⍵)}
 ⎕←+/saf i
 ⎕←+/∨/¨saf¨com¨i
