#! /usr/bin/env dyalogscript
i ← ⍎¨⊃⎕NGET './in/01.txt' 1


⎕← ×/ ui ⌷⍨⊂ 3↑ ⍒ idx ← +⌿ i ∘.= ui ← ∪i
⎕← ×/ ui ⌷⍨⊂ 3↑ ⍋ idx
⍝                                Unique indexes
⍝                 Count of each unique item   
⍝            Three largest/smallest indexes
⍝     Pick items
⍝  Reduce

