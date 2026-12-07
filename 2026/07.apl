#! /usr/bin/env dyalogscript
⎕CY'dfns'
i←{⍵⊆⍨~⍵∊' ',¯1∘⎕C⎕A}¨⊃⎕NGET 'in/07.txt' 1
find ← (⊃¨i)∘⍳

iskey←{∧/¯1∘⎕C⍛≠⍵}

f ← {
    iskey ⍵: ∇¨n←1↓⊃i[find⊂⍵]
    ⍎('-' ⎕R '¯')⍵
}

acc ← {
    l← ⍺ {⍵: ⍺ ⋄ acc/⍺}(1 2)∊⍨≡⍺
    r← ⍵ {⍵: ⍺ ⋄ acc/⍺}(1 2)∊⍨≡⍵
    (2=≡l)∧(2=≡r): ⊃2÷⍨l+⍥⊆r ⍝ Both absolute
    ⊃l+⍥⊆r ⍝ One relative
}

⎕← disp acc/f 'SHOVEL'

isnum←{∧/¯1∘⎕C⍛=⍵}

parse ← {
    isnum ⍵: ⍎('-' ⎕R '¯')⍵
    ⍵
}
acc ← {
    ∧/1000>|⍺:⍺+⍵
    ∧/1000>|⍵:⍺+⍵
    2÷⍨⍺+⍵
}

i←{parse¨⍵⊆⍨~⍵∊' ',¯1∘⎕C⎕A}¨⊃⎕NGET 'in/07.txt' 1

loc ← ↑i/⍨⊃¨2=⍴¨i  ⍝ Get known locations
equ ← ↑i/⍨⊃¨2≠⍴¨i  ⍝ Get unknown locations

nest ← {
    update ←{
        keys ← ⊃¨↓loc       ⍝ Get known location keys
        values ← ⊃¨↓⌽loc    ⍝ Get known location values
        o ←({values[keys ⍳ ⍵]}⍤0)@(∊∘keys)⍵ ⍝ Replace
        newknown←⍸∧/isnum¨1(↓⍤1)o
        newkeys ← ⊃¨(↓o)[newknown]
        newvalues ← acc/((1(↓⍤1)o)[newknown;])
        o ← o⌿⍨~((⍳≢o)∊newknown)
        loc ⊢← loc⍪⍉↑newkeys(,⍥⊂)newvalues
        o
    }

    iter ← {
        ∧/∧/~⍵∊⊃¨↓loc: ⍵
        update ⍵
    }

    equ←(iter⍣≡) ⍵
    ⍝⎕←disp equ
    ⍝⎕←disp loc

    hasvalues ← equ[⍸2=+/isnum¨equ;]
    ⍝(⊂⍤⍒⍛⌷⍤1)
    ⎕←disp hasvalues
    newleft ← equ[⍸2≠+/isnum¨equ;]

    newstart ← ⍉↑hasvalues[;3](,⍥⊂)hasvalues[;1]-hasvalues[;2]
    newstart ← loc⍪newstart[⍸~1000>+/¨newstart[;2];]
    loc ⊢← ↑∪↓loc⍪newstart
    newleft
}
⎕←disp ⍴(nest⍣2) equ
⎕←disp ⍴loc


