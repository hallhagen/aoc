 main1

 i←⊃⎕NGET'day1\test.txt' 1
 i←↓⍉⍎¨↑' '(≠⊆⊢)¨i
 ⎕←+/|↑-/{⍵[⍋⍵]}¨i
