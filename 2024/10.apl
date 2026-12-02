 main

 i←⍎¨↑⊃⎕NGET'day10/input.txt' 1
 startIndices←⊆¨⍸0=i
 l←⊃⍴i

 isInField←(∧/l∘≥∧1∘≤)
 dir←(1 0)(0 1)(¯1 0)(0 ¯1)

 sol←{
     lastpos←⊆⊃⌽↓⍵
     9=i[pos]:⍵
     newpos←dir∘.+⍨⊆pos
     newpos←newpos/⍨isInField¨newpos
     newpos←newpos/⍨i[newpos]=1+i[⊆pos]
     0=⍴newpos:⍬
     (⍺,pos)∘∇¨newpos
 }

 sol←{
     currentPaths←⍵
     currentPositions←⊃¨⌽¨currentPaths
     currentValue←∪i[currentPositions]
     nextPositions←dir∘+¨⊂¨currentPositions
     nextPositionsInRange←⊆¨isInField¨¨nextPositions
     nextInRangePositions←nextPositionsInRange{⍵/⍨⊃⍺}¨nextPositions
     nextPositionValues←i∘{⍺[⍵]}¨nextInRangePositions
     nextPositionValid←⊆¨(1+currentValue)∘=¨nextPositionValues
     nextValidPositions←nextPositionValid{⍵/⍨⊃⍺}¨nextInRangePositions
     hasValidPositions←↑,/0<⍴¨nextValidPositions

     currentValidPaths←currentPaths/⍨∨/¨↑¨nextPositionValid
     nextValidPositions←hasValidPositions/nextValidPositions

     paths←↑,/↑¨{⍺∘,¨⊂¨⍵}/¨currentValidPaths{(⊂⍺),(⊂⍵)}¨nextValidPositions
     paths
 }

 paths←(sol⍣9)startIndices
⎕←⍴∪{⍵[1 10]}¨paths
⎕←⍴∪paths
