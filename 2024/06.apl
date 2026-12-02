 main

⍝1
 i←↑⊃⎕NGET'day6/input.txt' 1
 dir←⊂¯1 0
 rotate←{⊂↑((0 ¯1)(1 0))+.×↑⍵}
 stones←⍸'#'∘=i
 start←⍸'^'∘=i
 startState←⊂start,dir
 l←⊃⍴i
 ⍝ Comment out during task 2
 potentialStonePositions ← ⍬

 isOutField←(∨/l∘<∨1∘>)

 getStraightLine←{
     pos dir←⊂¨⍵
     ⍝pos+dir×⍳1-⍨|+/⊃pos×dir
     straightLine←pos+dir×⍳l
     ⊃straightLine⊆⍨1-isOutField¨straightLine
 }

 solve←{
     lastState←⊃⌽⍵
     pos dir←⊂¨lastState
     straightLine←getStraightLine lastState
     isStoneFree←~straightLine∊⍺

     0=⊃isStoneFree: ⍺ ∇ ⍵,⊂pos, rotate dir ⍝Solves cases where stones make a corner

     newPositions←⊃isStoneFree⊆straightLine

     ⍝ Comment out during task 2, saves path
     potentialStonePositions⊢←∪potentialStonePositions,newPositions

     newStates←⌽¨dir∘,¨⊂¨newPositions
     visitedStates←⍵,newStates

     ∧/isStoneFree:⍴∪⊃¨visitedStates

     newPos←⊂⊃⊃⌽visitedStates
     newState←⊂newPos,rotate dir

     visitedStates←newState,⍨¯1↓visitedStates

     (⊢≢∪)visitedStates:0 ⍝Has looped

     ⍺ ∇ visitedStates
 }

 ⎕←sol←stones solve startState

 ⍝2
 nIter←⍴potentialStonePositions

 c←0
 solveWithAddedStone←{
     ⎕←100×nIter÷⍨c⊢←c+1
     newStones←(⊂⍵),stones
     0=newStones solve startState
 }

 ⍝⎕←⊃+/solveWithAddedStone¨potentialStonePositions
