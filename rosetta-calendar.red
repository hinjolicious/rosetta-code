Red [ "Print Calendar in six months across and for two rows - Hinjo, 20 July 2025" ]

months: system/locale/months

; get day from year, month, week, and weekday!
getday: function [y[integer!] m[integer!] w[integer!] wd[integer!]] [
	fd: to-date reduce [1 m y] ; first day!
	swd: fd/weekday + 1  if swd > 7 [swd: 1] ; shift from mon=1 to sun=1
	ofs: (w - 1) * 7 + (wd - swd) ; offset
	d: fd + ofs ; date
	either d/month = m [d/day][0] ; return day or zero!
]

; center string 
centr: function [str wid] [
	gap: wid - length? str
	lpad: to-integer gap / 2
	pad/left str wid - lpad
	pad str wid
]

either "" = y: ask "Year (ENTER for current): " [y: now/year][y: to-integer y]

print centr "[ S N O O P Y ]" 130 ; print snoopy block centered
print centr to-string y 130 ; print year

foreach r [[1 2 3 4 5 6][7 8 9 10 11 12]] [
	; print month's name
	foreach m r [
		prin rejoin [centr months/:m 21 " "]
	] print ""
	
	; print for each week across months
	foreach w [0 1 2 3 4 5 6] [
		; each months 
		foreach m r [
			either w = 0 [ ; print weekdays
				foreach d ["Su" "Mo" "Tu" "We" "Th" "Fr" "Sa"]  
					[prin [form pad d 3]]
			] [	
				foreach wd [1 2 3 4 5 6 7] [ ; print dates
					; reconstruct the day 
					either 0 < dt: getday y m w wd [
						prin [form pad/left dt 2]
					] [	
						prin "  "
					] prin " "
				]	
			] prin " "
		] print ""
	] print ""
]

comment { === OUPUT ===
Year (ENTER for current): 1969
                                                          [ S N O O P Y ]                                                         
                                                               1969                                                               
       January               February               March                 April                  May                   June         
Su Mo Tu We Th Fr Sa  Su Mo Tu We Th Fr Sa  Su Mo Tu We Th Fr Sa  Su Mo Tu We Th Fr Sa  Su Mo Tu We Th Fr Sa  Su Mo Tu We Th Fr Sa  
          1  2  3  4                     1                     1         1  2  3  4  5               1  2  3   1  2  3  4  5  6  7  
 5  6  7  8  9 10 11   2  3  4  5  6  7  8   2  3  4  5  6  7  8   6  7  8  9 10 11 12   4  5  6  7  8  9 10   8  9 10 11 12 13 14  
12 13 14 15 16 17 18   9 10 11 12 13 14 15   9 10 11 12 13 14 15  13 14 15 16 17 18 19  11 12 13 14 15 16 17  15 16 17 18 19 20 21  
19 20 21 22 23 24 25  16 17 18 19 20 21 22  16 17 18 19 20 21 22  20 21 22 23 24 25 26  18 19 20 21 22 23 24  22 23 24 25 26 27 28  
26 27 28 29 30 31     23 24 25 26 27 28     23 24 25 26 27 28 29  27 28 29 30           25 26 27 28 29 30 31  29 30                 
                                            30 31                                                                                   

         July                 August              September              October               November              December       
Su Mo Tu We Th Fr Sa  Su Mo Tu We Th Fr Sa  Su Mo Tu We Th Fr Sa  Su Mo Tu We Th Fr Sa  Su Mo Tu We Th Fr Sa  Su Mo Tu We Th Fr Sa  
       1  2  3  4  5                  1  2      1  2  3  4  5  6            1  2  3  4                     1      1  2  3  4  5  6  
 6  7  8  9 10 11 12   3  4  5  6  7  8  9   7  8  9 10 11 12 13   5  6  7  8  9 10 11   2  3  4  5  6  7  8   7  8  9 10 11 12 13  
13 14 15 16 17 18 19  10 11 12 13 14 15 16  14 15 16 17 18 19 20  12 13 14 15 16 17 18   9 10 11 12 13 14 15  14 15 16 17 18 19 20  
20 21 22 23 24 25 26  17 18 19 20 21 22 23  21 22 23 24 25 26 27  19 20 21 22 23 24 25  16 17 18 19 20 21 22  21 22 23 24 25 26 27  
27 28 29 30 31        24 25 26 27 28 29 30  28 29 30              26 27 28 29 30 31     23 24 25 26 27 28 29  28 29 30 31           
                      31                                                                30                                          

>> 
}