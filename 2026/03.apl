#! /usr/bin/env dyalogscript
i ← ↑⍸'#'=↑⊃ ⎕NGET 'in/03.txt' 1
f ← {
    rd ← (2 2 ⍴ 0 1 ¯1 0)+.× d ← ⍵-⍺    ⍝ Get edges of square with rotation matrix
    ⍺≡⍵: 0                              ⍝ Points are not squares
    0=∨/ i ∧.= ⍺ + rd: 0                ⍝ Check first vertex
    0=∨/ i ∧.= ⍺ + rd + d: 0            ⍝ Check second vertex
    ⍺≠⍥⊃⍵: 2                            ⍝ If selected points don't lie on the same line they only apply for task 2
    1
}
o←∘.f⍨↓i
⎕← 2÷⍨c←+/+/1=o
⎕← 4÷⍨c++/+/2=o

