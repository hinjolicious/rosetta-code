Red [ "Towers of Hanoi - Hinjo, 20 July 2025" ]
hanoi: function [n src tgt aux] [
    if n > 0 [
        hanoi n - 1 src aux tgt
        print ["Move from " src " to " tgt]
        hanoi n - 1 aux tgt src
    ]
]
hanoi 5 "A" "C" "B"

comment { ;=== OUTPUT ===
Move from  A  to  C
Move from  A  to  B
Move from  C  to  B
Move from  A  to  C
Move from  B  to  A
Move from  B  to  C
Move from  A  to  C
Move from  A  to  B
Move from  C  to  B
Move from  C  to  A
Move from  B  to  A
Move from  C  to  B
Move from  A  to  C
Move from  A  to  B
Move from  C  to  B
Move from  A  to  C
Move from  B  to  A
Move from  B  to  C
Move from  A  to  C
Move from  B  to  A
Move from  C  to  B
Move from  C  to  A
Move from  B  to  A
Move from  B  to  C
Move from  A  to  C
Move from  A  to  B
Move from  C  to  B
Move from  A  to  C
Move from  B  to  A
Move from  B  to  C
Move from  A  to  C
>> 
}