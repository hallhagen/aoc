 day4

 i←'@'=↑⊃⎕NGET'in/04.txt' 1

 iter←-∘(⊢∧{4≥+/+/⍵}⌺3 3)⍨
 ⎕←+/+/ -∘iter⍨ i
 ⎕←+/+/ -∘(iter⍣≡)⍨ i
