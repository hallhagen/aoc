 main

 i←'0',⍨⊃⊃⎕NGET'day9/input.txt' 1
 l←⌈2÷⍨⍴i
 ⎕PP←20

 disklens←⍎¨i
 disklocs←(0,⌽1↓⌽+\⍎¨i)
 disksize←+/disklens

 memlens spacelens←↓⍉disklens⍴⍨l,2
 memlocs spacelocs←↓⍉disklocs⍴⍨l,2
 idnums←1-⍨⍳l


 ⍝1
 ids←,↑¯1,⍨¨⊃,/idnums
 diskmapping←disklens/ids

 reversememory←⌽memlens/idnums
 targetsize←+/memlens
 targetsizememory←targetsize↑diskmapping
 targetinsertion←reversememory↑⍨+/¯1=targetsizememory
 o←targetinsertion@{⍵=¯1}targetsizememory

 ⎕←+/o×1-⍨⍳⍴o

⍝2
 reversememlens←⌽memlens
 reverseidnums←⌽idnums

 moveindex←{
     from to val←⍺
     A←⍵
     A←(A↑⍨from-1),(A↓⍨from)
     (A↑⍨to-1),val,(A↓⍨to-1)
 }

 insertatindex←{
     i val←⍺
     (⍵↑⍨i-1),val,(⍵↓⍨i-1)
 }

 removeindex←{
     (⍵↑⍨⍺-1),(⍵↓⍨⍺)
 }

 sol←{
     tmpmemlens tmpspacelens tmpmemlocs tmpspacelocs tmpidnums←⍵
     oldididx←tmpidnums⍳⍺
     oldmemlen←tmpmemlens[oldididx]
     oldmemloc←tmpmemlocs[oldididx]
     spacecheck←0>↑tmpspacelens-oldmemlen
     ∧/spacecheck:tmpmemlens tmpspacelens tmpmemlocs tmpspacelocs tmpidnums
     newmemidx←⊃⍸~spacecheck
     tmpspacelocs[newmemidx]≥tmpmemlocs[oldididx]:tmpmemlens tmpspacelens tmpmemlocs tmpspacelocs tmpidnums
     targetspaceloc←tmpspacelocs[newmemidx]

     ⍝Reduce space and add new 0 width space
     tmpspacelens[newmemidx]←tmpspacelens[newmemidx]-oldmemlen
     tmpspacelens←newmemidx 0 insertatindex tmpspacelens

     ⍝Increase old memory slot start index and add new space location
     tmpspacelocs[newmemidx]←tmpspacelocs[newmemidx]+oldmemlen
     tmpspacelocs←newmemidx targetspaceloc insertatindex tmpspacelocs

     ⍝Move memory length
     tmpmemlens←oldididx removeindex tmpmemlens
     tmpmemlens←(newmemidx+1)oldmemlen insertatindex tmpmemlens

     ⍝Move memory locs
     tmpmemlocs←oldididx removeindex tmpmemlocs
     tmpmemlocs←(newmemidx+1)targetspaceloc insertatindex tmpmemlocs

     tmpidnums←(oldididx(newmemidx+1)⍺)moveindex tmpidnums
     tmpmemlens tmpspacelens tmpmemlocs tmpspacelocs tmpidnums
 }
 ⍝o←test/⌽(⊂memlens spacelens memlocs spacelocs idnums),⊃reverseidnums
 fmemlens fspacelens fmemlocs fspacelocs fidnums←⊃sol/⌽(⊂memlens spacelens memlocs spacelocs idnums),reverseidnums
 ⎕←+/(fmemlens×(1-⍨fmemlocs)×fidnums)+fidnums×2÷⍨fmemlens×1+fmemlens
