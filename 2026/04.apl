#! /usr/bin/env dyalogscript
i ← ⊃ ⎕NGET 'in/04.txt' 1

fits←{2>≢∪⍵~'?'}
⍝       Number of unique chars except '?'
⍝     If it's less than two the column matches

lenmatch←{∧/fits¨↓⍉(⍺,⍨⌈n÷⍺)⍴⍵,'?'⍴⍨⍺|⍨n←⍴⍵}
⍝                               Pad ⍵ with '?' to divisible length
⍝                   Reshape ⍵ into a matrix with ⍺ rows
⍝           Check each column to see if it's printable
⍝         Return true if all columns are printable

⎕←+/{⊃⍸(⍳⍴⍵)∘.lenmatch⊂⍵}¨i
⎕←+/{⊃⍸(⍳⍴⍵)∘.lenmatch⊂⍵}⊃,/i
⍝      Check all possible lengths of patterns

