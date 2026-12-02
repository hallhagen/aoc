main2 ← {
    input ← loadData 1
    numbers ← 'one' 'two' 'three' 'four' 'five' 'six' 'seven' 'eight' 'nine'
    numberMatches ← +⌿(⍳9) (×⍤0 1) (numbers ∘.⍷ input)

    reversedInput ← ⌽¨input
    reversedNumbers ← ⌽¨numbers
    reversedNumberMatches ← +⌿(⍳9) (×⍤0 1) (reversedNumbers ∘.⍷ reversedInput)

    firstDigitReplaced ← numberMatches {((⍕(⊃(⊂⍸)⌷⊢)⍺)@(⍸⍺>0))⍵}¨ input
    lastDigitReplaced ← ⌽¨ reversedNumberMatches {((⍕(⊃(⊂⍸)⌷⊢)⍺)@(⍸⍺>0))⍵}¨ reversedInput

    firstDigit ← ('.*?(\d).*' ⎕R '\1')¨ firstDigitReplaced
    lastDigit ← ('.*?(\d).*' ⎕R '\1')¨ ⌽¨lastDigitReplaced

    calibrationValues ← ↑firstDigit,.(⊂,)lastDigit
    +/⍎¨ calibrationValues
}
