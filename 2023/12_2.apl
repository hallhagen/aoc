task2
⍝input ← {⍵⊆⍨~⍵∊', '}¨ ⊃ ⎕NGET './test.txt' 1
input ← {⍵⊆⍨~⍵∊', '}¨ loadData 12
strings ← ⊃¨input
digits ← ⍎¨¨1↓¨input
strings ← {⍵,'?',⍵,'?',⍵,'?',⍵,'?',⍵}¨strings
digits← {⍵,⍵,⍵,⍵,⍵}¨digits
input ← strings,⍥⊂¨digits

replaceFirst ← {0=+/'?'=⍵: ⍵ ⋄ (⍺@(⍵⍳'?')) ⍵}
checkCount ← {⍺(=⍥(+/))'#'=⍵}
checkOverfill ← {⍺(<⍥(+/))'#'=⍵}
checkMatch ← {⍺≠⍥≢(⍵⊆⍨'#'=⍵): 0 ⋄ ∧/⍺=≢¨⍵⊆⍨'#'=⍵}

firstComplete ← {{⍵/⍨~×+\'?'∊¨⍵}⍵⊆⍨~⍵∊'.'}
isPossible ← {{(∧/1 1 ⍉⍵)∧(≥/⍴⍵)}⍺∘.=≢¨firstComplete⍵}

main ← {
    s ← ⊃⍵
    d ← 2⊃⍵
    qExists ← ×+/'?'=s
    overfill ← d checkOverfill s
    matches ← d checkMatch s
    possible ← d isPossible s

    matches ∧ ~qExists: 1
    qExists ∧ possible ∧ ~overfill: (∇('#'replaceFirst s)(,⍥⊂)d) + (∇('.'replaceFirst s)(,⍥⊂)d)
        0
}

+/main¨input
