#! /usr/bin/env dyalogscript
⎕CY'dfns'
i ← ⊃ ⎕NGET 'in/06.txt' 1
a←{⍎¨⍵⊆⍨~⍵∊',-'}¨i ⍝ Remove all extra chars
start ← ⊃¨a ⍝ Start nodes
target ← 1∘↓¨a ⍝ Target nodes
graph ← {{⍵/⍳⍴⍵}¨↓⍵}∘{⍵∨⍉⍵}∘{⍉(⍳⍴⍵)∘.∊⍵}(target@start)(⊂⍬)⍴⍨⌈/start
⍝                                       Create nested array with graph
⍝       Use dfns definition to remove directionality from graph

⍝ Get length of paths from corners to each node
corners ← ⍸2=⊃¨⍴¨graph ⍝ Get corners by filtering for nodes with 2 edges
spanningtrees ← graph∘span¨corners
cornerpaths ← 1-⍨⊃¨⍴¨spanningtrees∘.stpath ⍳⍴ graph

⍝ Build indices for all nodes
gridsize ← ⌈/∪4÷⍨+⌿cornerpaths
y←2÷⍨ gridsize -⍨+⌿cornerpaths[2 1;] ⍝ [2 1] decides the orientation of the grid
x←2÷⍨ gridsize+--⌿cornerpaths[2 1;] ⍝ and was bruteforced by hand for task 2
idx ← ↓⍉↑y,⍥⊂x

⎕←⍸ idx≡¨⊂2÷⍨gridsize,gridsize ⍝ Find middle element for task 1
⎕←disp (⊂20 26)+idx[1 2 3 2026] ⍝ Brute force offset after orientation is done
