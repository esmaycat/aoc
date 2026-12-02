⎕IO←0
x←⊃⊃⎕NGET'/dev/stdin'1
f←{+/2{⍺≥⍵:6+⍵-⍺⋄⍵-⍺}/0,'roygbv'⍳⍵}
⎕←f x
⎕←f x[⍋'rvbgyo'⍳x]
