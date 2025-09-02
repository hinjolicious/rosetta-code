Red [ "PRINT CALENDAR IN SIX MONTHS ACROSS AND FOR TWO ROWS - HINJO, 20 JULY 2025" ]

MONTHS: SYSTEM/LOCALE/MONTHS

; GET DAY FROM YEAR, MONTH, WEEK, AND WEEKDAY!
GETDAY: FUNCTION [Y[INTEGER!] M[INTEGER!] W[INTEGER!] WD[INTEGER!]] [
   FD: TO-DATE REDUCE [1 M Y] ; FIRST DAY!
   SWD: FD/WEEKDAY + 1  IF SWD > 7 [SWD: 1] ; SHIFT FROM MON=1 TO SUN=1
   OFS: (W - 1) * 7 + (WD - SWD) ; OFFSET
   D: FD + OFS ; DATE
   EITHER D/MONTH = M [D/DAY][0] ; RETURN DAY OR ZERO!
]

; CENTER STRING 
CENTR: FUNCTION [STR WID] [
   GAP: WID - LENGTH? STR
   LPAD: TO-INTEGER GAP / 2
   PAD/LEFT STR WID - LPAD
   PAD STR WID
]

EITHER "" = Y: ASK "YEAR (ENTER FOR CURRENT): " [Y: NOW/YEAR][Y: TO-INTEGER Y]

PRINT CENTR "[ S N O O P Y ]" 130 ; PRINT SNOOPY BLOCK CENTERED
PRINT CENTR TO-STRING Y 130 ; PRINT YEAR

FOREACH R [[1 2 3 4 5 6][7 8 9 10 11 12]] [
   ; PRINT MONTH'S NAME
   FOREACH M R [
      PRIN REJOIN [CENTR UPPERCASE MONTHS/:M 21 " "]
   ] PRINT ""
   
   ; PRINT FOR EACH WEEK ACROSS MONTHS
   FOREACH W [0 1 2 3 4 5 6] [
      ; EACH MONTHS 
      FOREACH M R [
         EITHER W = 0 [ ; PRINT WEEKDAYS
            FOREACH D ["SU" "MO" "TU" "WE" "TH" "FR" "SA"]  
               [PRIN [FORM PAD D 3]]
         ] [   
            FOREACH WD [1 2 3 4 5 6 7] [ ; PRINT DATES
               ; RECONSTRUCT THE DAY 
               EITHER 0 < DT: GETDAY Y M W WD [
                  PRIN [FORM PAD/LEFT DT 2]
               ] [   
                  PRIN "  "
               ] PRIN " "
            ]  
         ] PRIN " "
      ] PRINT ""
   ] PRINT ""
]

comment {=== OUTPUT ===
YEAR (ENTER FOR CURRENT): 1969
                                                          [ S N O O P Y ]                                                         
                                                               1969                                                               
       JANUARY               FEBRUARY               MARCH                 APRIL                  MAY                   JUNE         
SU MO TU WE TH FR SA  SU MO TU WE TH FR SA  SU MO TU WE TH FR SA  SU MO TU WE TH FR SA  SU MO TU WE TH FR SA  SU MO TU WE TH FR SA  
          1  2  3  4                     1                     1         1  2  3  4  5               1  2  3   1  2  3  4  5  6  7  
 5  6  7  8  9 10 11   2  3  4  5  6  7  8   2  3  4  5  6  7  8   6  7  8  9 10 11 12   4  5  6  7  8  9 10   8  9 10 11 12 13 14  
12 13 14 15 16 17 18   9 10 11 12 13 14 15   9 10 11 12 13 14 15  13 14 15 16 17 18 19  11 12 13 14 15 16 17  15 16 17 18 19 20 21  
19 20 21 22 23 24 25  16 17 18 19 20 21 22  16 17 18 19 20 21 22  20 21 22 23 24 25 26  18 19 20 21 22 23 24  22 23 24 25 26 27 28  
26 27 28 29 30 31     23 24 25 26 27 28     23 24 25 26 27 28 29  27 28 29 30           25 26 27 28 29 30 31  29 30                 
                                            30 31                                                                                   

         JULY                 AUGUST              SEPTEMBER              OCTOBER               NOVEMBER              DECEMBER       
SU MO TU WE TH FR SA  SU MO TU WE TH FR SA  SU MO TU WE TH FR SA  SU MO TU WE TH FR SA  SU MO TU WE TH FR SA  SU MO TU WE TH FR SA  
       1  2  3  4  5                  1  2      1  2  3  4  5  6            1  2  3  4                     1      1  2  3  4  5  6  
 6  7  8  9 10 11 12   3  4  5  6  7  8  9   7  8  9 10 11 12 13   5  6  7  8  9 10 11   2  3  4  5  6  7  8   7  8  9 10 11 12 13  
13 14 15 16 17 18 19  10 11 12 13 14 15 16  14 15 16 17 18 19 20  12 13 14 15 16 17 18   9 10 11 12 13 14 15  14 15 16 17 18 19 20  
20 21 22 23 24 25 26  17 18 19 20 21 22 23  21 22 23 24 25 26 27  19 20 21 22 23 24 25  16 17 18 19 20 21 22  21 22 23 24 25 26 27  
27 28 29 30 31        24 25 26 27 28 29 30  28 29 30              26 27 28 29 30 31     23 24 25 26 27 28 29  28 29 30 31           
                      31                                                                30                                          

>> 
}