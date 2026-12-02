task1
test ← ↑ ('S' ⎕R '0' ) ⊃ ⎕NGET (path,'\test.txt') 1
input ← ↑ ('S' ⎕R '0' ) ⊃ ⎕NGET (path,'\input.txt') 1
cells ← {⊂⍵}⌺ 3 3 ⊢ test
