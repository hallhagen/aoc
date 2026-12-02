 day3

i←⍎¨¨⊃⎕NGET'in/03.txt' 1

sol1←{
    maxTail←1↓⌽⌈\⌽⍵
    head←¯1↓⍵
    ⌈/maxTail+head×10
}

search←{
    ⌈\⍵+⍺
}

sol2←{
    rotated←¯11↓[2]↑(0,⍳11)⌽¨⊂⍵
    scaled←(⌽10*(¯1+⍳12))(×⍤0 1)rotated
    ⌈/↑search/↓⊖0⍪scaled
}

⎕←+/sol1¨i
⎕←+/sol2¨i ⍝168530919072287 too low
         ⍝173577199527257 right!


⍝golf

i←⍎¨¨⊃⎕NGET'in/03.txt' 1

sol1←{⌈/↑{⌈\⍵+⍺}/↓⊖0⍪(⌽10*(¯1+⍳2))(×⍤0 1)¯1↓[2]↑(0,⍳1)⌽¨⊂⍵}
sol2←{⌈/↑{⌈\⍵+⍺}/↓⊖0⍪(⌽10*(¯1+⍳12))(×⍤0 1)¯11↓[2]↑(0,⍳11)⌽¨⊂⍵}

⎕←+/sol1¨i
⎕←+/sol2¨i
