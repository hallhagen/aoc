task2
⎕PP ← 17
input ← loadData 11
gal ← ⍸↑'#'=input
ycoords ← ⊃¨⍳⍴↑input
xcoords ← ⊃¨⌽¨⍳⍴↑input
xExp ← 999999 × +\∧⌿'.'=↑input
yExp ← 999999 × +\∧/'.'=↑input
ycoords ← yExp+[1]ycoords
xcoords ← xExp+[2]xcoords
coordsExp ← xcoords,¨ycoords
newCoords ← coordsExp[gal]
2÷⍨+/+⌿ ∘.{+/(⊢××)⍺-⍵}⍨ newCoords
