#! /usr/bin/env dyalogscript
⎕CY'dfns'
isnum←{∧/¯1∘⎕C⍛=⍵}
parse ← { isnum ⍵: ⍎('-' ⎕R '¯')⍵ ⋄ ⍵}
i←{parse¨⍵⊆⍨~⍵∊' ',¯1∘⎕C⎕A}¨⊃⎕NGET 'in/07.txt' 1
loc ← i/⍨⊃¨2=⍴¨i  ⍝ Get known locations
equ ← i/⍨⊃¨2≠⍴¨i  ⍝ Get unknown locations

replace ← {
    keys ← ⊃¨⍺       ⍝ Get known location keys
    values ← ⊃¨⌽¨⍺    ⍝ Get known location values
    keys∊⍨⊆⍵: ⊃values[keys ⍳ ⊆⍵]
    ⍵
}

reducesimple ← {
    o ← ⊃⍵[2]+⍵[3]
    ∧/20000>o : ⍵[1],⊂o
    ⍵[1],⊂o÷2
}

reduceunsimple ← {
    nums ←⍵/⍨isnum¨⍵
    opt1 ← nums[2]-⍨2×nums[1]
    opt2 ← nums[2]-⍨nums[1]
    ∨/(|10000-⊃opt1)<(|10000-⊃opt2): (⍵~nums),⊆opt1
    (⍵~nums),⊆opt2
}

reduce ← {
    nindex ← ⊃⍸~isnum¨⍵
    nindex=1: reducesimple ⍵
    reduceunsimple ⍵
}

sol ← {
    keys ← ⊃¨⍺       ⍝ Get known location keys
    values ← ⊃¨⌽¨⍺    ⍝ Get known location values
    replaced ← ⍺∘replace¨¨⍵
    ⍵≡replaced: ⍵
    reducable ← 2=+/¨isnum¨¨replaced
    reduced ← reduce¨replaced/⍨reducable
    newloc←⍺,reduced
    newequ←replaced/⍨~reducable
    newloc ∇ newequ
}
⎕←disp nequ ← ↑loc sol equ

