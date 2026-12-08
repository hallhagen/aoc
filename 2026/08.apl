#! /usr/bin/env dyalogscript
⎕CY'dfns'


sol ← {
    l←⍴⍺
    segstart ← {1+l+2÷⍨⍵×⍵-1}
    idx ← 1+⌊¯.5+.5*⍨.25+2×⍵-l+1
    s← (⍵+1)-⍨(segstart idx)+2×idx
    s≤⍴⍺: ⊃⍺[s]
    ⍺ ∇ s
}

⎕←disp 'wfcvhqpj'∘sol¨1672+⍳16
⎕←disp 'wfcvhqpj'∘sol¨(100000000000000+1672)+⍳16
