 day7


i←↓~'.'=↑⊃⎕NGET'in/07.txt' 1
'ascan' ⎕CY 'dfns'

paths←↑{({⍵-⍨+/⊢⌺3⊢⍵}⍺×⍵)+(⍺×⍵≠×⍺)} ascan i

⎕←+/,×(↑¯1↓paths)∧(↑1↓i)
⎕←+/¯1↑paths
