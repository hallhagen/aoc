#! /usr/bin/env dyalogscript
i ← ↑⊃ ⎕NGET 'in/04.txt' 1
fits←{⊃2>⍴∪⍵~'?'}
lenmatch←{∧/fits¨↓⍉(⍺,⍨⌈⍺÷⍨⍴⍵)⍴⍵,(⍺|⍨⍴⍵)⍴'?'}
⎕←+/{⊃⍸(⍳⍴⍵)∘.lenmatch⊂⍵~' '}¨ ↓i
⎕←+/{⊃⍸(⍳⍴⍵)∘.lenmatch⊂⍵~' '}' '~⍨,i

