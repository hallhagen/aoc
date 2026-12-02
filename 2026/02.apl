#! /usr/bin/env dyalogscript
i ← ⊃⊃ ⎕NGET 'in/02.txt' 1
⎕ ← +/(⊢+(6×0∘≥))¨ ¯2-/'roygbv'∘⍳¨'r',↑i(⍪⍥⊂)i['rvbgyo'(⍋⍳)i]
⍝                                            Sort input according to max distance for task 2
⍝                                     Create matrix with task 1 as first row and task 2 as second row
⍝                                 Prepend initial state
⍝                  Get pairwise distances
⍝     Add 6 if distance is negative
⍝   Sum all steps

