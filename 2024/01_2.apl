 main2

 i←⊃⎕NGET'day1\input.txt' 1
 i←↓⍉⍎¨↑' '(≠⊆⊢)¨i
 ⎕←+/(⊃i)×+/↑∘.=/i
