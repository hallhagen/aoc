task1
I←⌷⍨∘⊃⍨⍤0 99 ⍝ Sane indexing
input ← ↑⊃⎕NGET './test.txt' 1
startIndex ← ⍸'S' = input
startConf ← {⍵@(1+⍳⍴⍵)⊢0⍴⍨2+⍴⍵} (1@startIndex)0⍴⍨⍴input
numInput ← '.L|JF-7S'⍳input
⍝maps ← (⊢,¨{⍳⍴⍵})'.L|JF-7S'

onesIndex ← ⍸1=startConf

startConf ← startConf + (test@(onesIndex {(⍺-2)+¨⍳⍴⍵} test)) startConf

(test @ ((2 3){(⊂⍺-1 1)+¨⍳⍴⍵} test)) 6 6 ⍴ 0
