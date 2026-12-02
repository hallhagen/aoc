 day1

 i←⊃⎕NGET'in/01.txt' 1

 values←⍎¨1↓¨i
 dir←¯1+2×'R'=⊃¨i
 positions←50,50++\dir×values

 at0←0=100|positions
 crossings←(+/0=100|¯1↓⊣-∘(⍳∘|××)-)/¨2,/positions

 ⎕←sol1←+/at0
 ⎕←sol2←sol1++/crossings
