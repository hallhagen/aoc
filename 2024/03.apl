main

i← ⊃,/⊃⎕NGET'day3/input.txt' 1
s ← ⊃,/⊃¨'don''t()'∘((~⍷)⊆⊢)¨'do()'((~⍷)⊆⊢)i
calc ← {+/×/⍎¨↑ ⎕D∘(~⍤(~∊)⍨⊆⊢)¨('mul\(\d*,\d*\)' ⎕S {⍵.Match})⍵}

⎕ ← calc i
⎕ ← calc s
