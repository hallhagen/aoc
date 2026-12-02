 day2

 ⎕PP←15
 i←↑('-'∘≠⍛⊆)¨(','∘≠⍛⊆)⊃⊃⎕NGET'in/02.txt' 1
 sameLength←∊=/¨⍴¨¨↓i
 oddLength←∊∧/¨2|¨⍴¨¨↓i
⍝i←i⌿⍨~oddLength∧sameLength
 niceI←i⌿⍨sameLength∧~oddLength
 badI←i⌿⍨~sameLength
 betterI←↑{⍵[⍋⍵]}¨{,↑⍵⊆⍨~2|∊⍴¨⍵}¨↓badI,↑{(⊂⍵⍴'9'),(⊂'1',⍵⍴'0')}¨∊⌊/⍴¨badI
 j←niceI⍪betterI

 sol1←{
     halfA←⍎⍺↑⍨2÷⍨⍴⍺
     halfW←⍎⍵↑⍨2÷⍨⍴⍵
     range←⍕¨halfA(⊣,⊣+∘⍳-⍨)halfW
     mirroredRange←⍎¨{,⍨⍵}¨range

     filteredMirroredRange←mirroredRange⊆⍨((⍎⍺)≤mirroredRange)∧((⍎⍵)≥mirroredRange)

     ⍝⎕←⍺,' ',⍵
     ⍝⎕←range
     ⍝⎕←mirroredRange
     ⍝⎕←filteredMirroredRange
     ⍝⎕←''
     +/↑filteredMirroredRange
 }

 ⎕←+/∊sol1/¨↓j

 i←↑('-'∘≠⍛⊆)¨(','∘≠⍛⊆)⊃⊃⎕NGET'in/02m.txt' 1

 sol2←{
    l←⍴⍵
    lengths←¯1↓(∪⊢∨⍳)l
    muls←lengths⍨l
    left←⍎¨⍺∘(↑⍨)¨lengths
    right←⍎¨⍵∘(↑⍨)¨lengths
    n←∊⍎¨l∘⍴¨⍕¨⊃,/left(⊣,⊣+∘⍳-⍨)¨right
    +/∪∊n⊆⍨((⍎⍺)≤n)∧((⍎⍵)≥n)
 }


⎕←+/sol2/¨↓50↑i ⍝85600847547 Too high
