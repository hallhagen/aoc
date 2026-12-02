 main

 ⎕PP ← 20
i←':'(≠⊆⊢)¨⊃⎕NGET'day7/input.txt' 1
targets ←⍎¨⊃¨i
seqs←' '∘(≠⊆⊢)¨⊃¨1∘↓¨i
input ← targets,⍥⊂¨seqs
cat ← 0

sol ← {
    target nums ← ⍵
    1=⍴nums: target = ⍎⊃nums
    head ← 2↑nums
    tail ← 2↓nums
    add ← ∇target,⊂tail,⍨⊂⍕+/⍎¨head
    mul ← ∇target,⊂tail,⍨⊂⍕×/⍎¨head
    cat ← ∇target,⊂tail,⍨,/head
    add+mul+cat
}

o←⊃¨sol¨input

⍝1
⎕←+/⊃¨input/⍨0≠o
