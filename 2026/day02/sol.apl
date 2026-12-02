⍝ AOC 2026 Day 2 – expect input on stdin
⎕IO←0
x←⊃⊃⎕NGET'/dev/stdin'1
f←{+/2{⍺≥⍵:6+⍵-⍺⋄⍵-⍺}/0,'roygbv'⍳⍵}
⎕←f x              ⍝ Part 1
⎕←f x[⍋'rvbgyo'⍳x] ⍝ Part 2
