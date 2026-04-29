Snake;f;pbk;_
 ⍝ Call me this way, Bro: '-'⎕ed'∆'⋄Snake
 ppp←(2÷⍨1 0J1+.×⍴∆)++\×\(0J1*1 3,4⍴4)[?9⍴5]⊣∆←' ⌺'[1+T←1,1,⍨1⍪1⍪⍨16 32⍴0]    ⍝ screen&snake init
 T[9 11∘○¨ppp]←1⊣_←⍞⊣ddd←0J1⊣⎕←'Use F11-F12'⊣∆[9 11∘○¨ppp]←'Hit∘Enter'        ⍝ game init
 11 12 ⎕PFKEY⍨¨(⊂⊂'ER'),⍨¨'¯1' '1',⍨¨⊂'ddd(⊢×0j1*∘|9○⊣)←'⊣pbk←⎕PFKEY¨11 12    ⍝ key bind&bk
 f←{⎕EX'ddd' 'ppp' 'T' ⋄ pbk ⎕PFKEY 11 12}⍤({T[(¯1∊T)↓(⊢⌷⍨?⍤≢)⍸0=T]←¯1        ⍝ clean,apple
     ppp↓⍨←-~T[⊂9 11○⊃⌽ppp]←¯1=T[⊂9 11○ddd+⊃ppp]                              ⍝ tail upd
     T[⊂9 11○ppp,⍨←ddd+⊃ppp](1+=)←1                                           ⍝ head upd
     T⊣⎕DL 3÷≢ppp⊣##.∆←↑(⊂¯20↑'Score: ',⍕¯9+≢ppp),↓'○⢁⎕*'[2+T]}⍣(2∊⊣))& ⋄ f ⍬ ⍝ drw,delay,until
