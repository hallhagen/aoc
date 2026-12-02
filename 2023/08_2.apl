task2
input ← {⍵⊆⍨⍵∊⎕A}¨loadData 8
i←,↑1+×76-⍨⎕UCS¨⊃input
m ← {1+↑26∘⊥¨65-⍨⎕UCS¨⍵}¨ 2↓input
places ← ⊃¨m
values ← 1∘↓¨m
targets ← {1+↑26∘⊥¨65-⍨⎕UCS¨⍵} 'CJZ' 'ZZZ' 'SLZ' 'QCZ' 'PFZ' 'GNZ'
starts ← {1+↑26∘⊥¨65-⍨⎕UCS¨⍵} 'FXA' 'FSA' 'JVA' 'QXA' 'KNA' 'AAA'
stepsCount ← 0
a←(values@places)(26*3)⍴(⊂0 0)
↑starts∘.,⊂i ⍝Add i to each start
↑,/(2↑[2]test),⊂i ⍝Add i to each row
{stepsCount+←1 ⋄ t←(2↓[2]⍵) ⋄ target=⊃⍵: stepsCount-1 ⋄ ∧/(6 0)=⍴t: ∇(a[⊂2↑⍵]),i ⋄ ∇(a[⊂2↑⍵]),t} start,i
