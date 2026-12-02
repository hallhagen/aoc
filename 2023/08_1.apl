task1
input ← {⍵⊆⍨⍵∊⎕A}¨loadData 8
i←,↑1+×76-⍨⎕UCS¨⊃input
m ← {1+↑26∘⊥¨65-⍨⎕UCS¨⍵}¨ 2↓input
places ← ⊃¨m
values ← 1∘↓¨m
target ← 17576
start ← 1
stepsCount ← 0
a←(values@places)(26*3)⍴(⊂0 0)
{stepsCount+←1 ⋄ t←(2↓⍵) ⋄ target=⊃⍵: stepsCount-1 ⋄ 0=⍴t: ∇(a[⊂2↑⍵]),i ⋄ ∇(a[⊂2↑⍵]),t} start,i
