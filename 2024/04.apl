 main

⍝1
 i←↑⊃⎕NGET'day4/input.txt' 1
 rots←{(⊂⊖⍉⊖⍉⊖⍉⍵),(⊂⊖⍉⊖⍉⍵),(⊂⊖⍉⍵),(⊂⍵)}
 diags←{⍵⊂⍤⊢⌸⍥,⍨+/↑⍳⍴⍵}
 r←rots i
 d←diags¨r
 w←⍉⍪'XMAS'
 rs←+/+⌿⊃+/w∘⍷¨r
 ds←+/+⌿¨+/¨'XMAS'∘⍷¨⊃,/d
 ⎕←rowcolsum+diagsum

⍝2
 s←({⊂⍵}⌺3 3)i
 ⎕←+/+⌿{2=+/⊃¨'MAS'∘⍷¨1 1∘⍉¨rots ⍵}¨s
