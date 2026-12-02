task1
input ← loadData 11
coords ← ⍸↑'#'=input
⍝maps ← (coords@coords) 0 ⍴⍨ ⍴↑input
ycoords ← ⊃¨⍳⍴↑input
xcoords ← ⊃¨⌽¨⍳⍴↑input
xExp ← +\∧⌿'.'=↑input
yExp ← +\∧/'.'=↑input
ycoords ← yExp+[1]ycoords
xcoords ← xExp+[2]xcoords
coordsExp ← xcoords,¨ycoords
newCoords ← coordsExp[coords]
2÷⍨+/+⌿ ∘.{+/(⊢××)⍺-⍵}⍨ newCoords
