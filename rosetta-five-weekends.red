Red [ "Five Weekends - Hinjo, 20 July 2025" ]

; get day from year, month, week, and weekday!
getday: function [y[integer!] m[integer!] w[integer!] wd[integer!]] [
	fd: to-date reduce [1 m y] ; first day!
	swd: fd/weekday + 1  if swd > 7 [swd: 1] ; shift from mon=1 to sun=1
	ofs: (w - 1) * 7 + (wd - swd) ; offset
	d: fd + ofs ; date
	either d/month = m [d/day] [0] ; return day or zero!
]

mo: system/locale/months
tfw: 0 ; total five weekends
boring: 0 ; total boring years
awesome: 0 ; total owesome years

y: 1900  while [y <= 2100] [  fwy: 0 ; five weekends in year
	prin [y]
    foreach m [1 3 5 7 8 10 12] [
		if 1 = d: getday y m 1 6 [  fwy: fwy + 1
			prin [" " mo/:m]
        ]
    ] 
	tfw: tfw + fwy
	either fwy > 0 [
		print [" ==> Five weekends: " fwy]
		if fwy > 1 [ awesome: awesome + 1]
	][
		boring: boring + 1
		print [" ==> Boring year!"]
	]
	y: y + 1
]
print ["Total five weekends: " tfw]
print ["Total boring years: " boring]
print ["Total years with multiple five weekends months: " awesome]

comment {=== OUTPUT ===
1900 ==> Boring year!
1901  March ==> Five weekends:  1
1902  August ==> Five weekends:  1
1903  May ==> Five weekends:  1
1904  January  July ==> Five weekends:  2
1905  December ==> Five weekends:  1
1906 ==> Boring year!
1907  March ==> Five weekends:  1
1908  May ==> Five weekends:  1
1909  January  October ==> Five weekends:  2
1910  July ==> Five weekends:  1
1911  December ==> Five weekends:  1
1912  March ==> Five weekends:  1
1913  August ==> Five weekends:  1
1914  May ==> Five weekends:  1
1915  January  October ==> Five weekends:  2
1916  December ==> Five weekends:  1
1917 ==> Boring year!
1918  March ==> Five weekends:  1
1919  August ==> Five weekends:  1
1920  October ==> Five weekends:  1
1921  July ==> Five weekends:  1
1922  December ==> Five weekends:  1
1923 ==> Boring year!
1924  August ==> Five weekends:  1
1925  May ==> Five weekends:  1
1926  January  October ==> Five weekends:  2
1927  July ==> Five weekends:  1
1928 ==> Boring year!
1929  March ==> Five weekends:  1
1930  August ==> Five weekends:  1
1931  May ==> Five weekends:  1
1932  January  July ==> Five weekends:  2
1933  December ==> Five weekends:  1
1934 ==> Boring year!
1935  March ==> Five weekends:  1
1936  May ==> Five weekends:  1
1937  January  October ==> Five weekends:  2
1938  July ==> Five weekends:  1
1939  December ==> Five weekends:  1
1940  March ==> Five weekends:  1
1941  August ==> Five weekends:  1
1942  May ==> Five weekends:  1
1943  January  October ==> Five weekends:  2
1944  December ==> Five weekends:  1
1945 ==> Boring year!
1946  March ==> Five weekends:  1
1947  August ==> Five weekends:  1
1948  October ==> Five weekends:  1
1949  July ==> Five weekends:  1
1950  December ==> Five weekends:  1
1951 ==> Boring year!
1952  August ==> Five weekends:  1
1953  May ==> Five weekends:  1
1954  January  October ==> Five weekends:  2
1955  July ==> Five weekends:  1
1956 ==> Boring year!
1957  March ==> Five weekends:  1
1958  August ==> Five weekends:  1
1959  May ==> Five weekends:  1
1960  January  July ==> Five weekends:  2
1961  December ==> Five weekends:  1
1962 ==> Boring year!
1963  March ==> Five weekends:  1
1964  May ==> Five weekends:  1
1965  January  October ==> Five weekends:  2
1966  July ==> Five weekends:  1
1967  December ==> Five weekends:  1
1968  March ==> Five weekends:  1
1969  August ==> Five weekends:  1
1970  May ==> Five weekends:  1
1971  January  October ==> Five weekends:  2
1972  December ==> Five weekends:  1
1973 ==> Boring year!
1974  March ==> Five weekends:  1
1975  August ==> Five weekends:  1
1976  October ==> Five weekends:  1
1977  July ==> Five weekends:  1
1978  December ==> Five weekends:  1
1979 ==> Boring year!
1980  August ==> Five weekends:  1
1981  May ==> Five weekends:  1
1982  January  October ==> Five weekends:  2
1983  July ==> Five weekends:  1
1984 ==> Boring year!
1985  March ==> Five weekends:  1
1986  August ==> Five weekends:  1
1987  May ==> Five weekends:  1
1988  January  July ==> Five weekends:  2
1989  December ==> Five weekends:  1
1990 ==> Boring year!
1991  March ==> Five weekends:  1
1992  May ==> Five weekends:  1
1993  January  October ==> Five weekends:  2
1994  July ==> Five weekends:  1
1995  December ==> Five weekends:  1
1996  March ==> Five weekends:  1
1997  August ==> Five weekends:  1
1998  May ==> Five weekends:  1
1999  January  October ==> Five weekends:  2
2000  December ==> Five weekends:  1
2001 ==> Boring year!
2002  March ==> Five weekends:  1
2003  August ==> Five weekends:  1
2004  October ==> Five weekends:  1
2005  July ==> Five weekends:  1
2006  December ==> Five weekends:  1
2007 ==> Boring year!
2008  August ==> Five weekends:  1
2009  May ==> Five weekends:  1
2010  January  October ==> Five weekends:  2
2011  July ==> Five weekends:  1
2012 ==> Boring year!
2013  March ==> Five weekends:  1
2014  August ==> Five weekends:  1
2015  May ==> Five weekends:  1
2016  January  July ==> Five weekends:  2
2017  December ==> Five weekends:  1
2018 ==> Boring year!
2019  March ==> Five weekends:  1
2020  May ==> Five weekends:  1
2021  January  October ==> Five weekends:  2
2022  July ==> Five weekends:  1
2023  December ==> Five weekends:  1
2024  March ==> Five weekends:  1
2025  August ==> Five weekends:  1
2026  May ==> Five weekends:  1
2027  January  October ==> Five weekends:  2
2028  December ==> Five weekends:  1
2029 ==> Boring year!
2030  March ==> Five weekends:  1
2031  August ==> Five weekends:  1
2032  October ==> Five weekends:  1
2033  July ==> Five weekends:  1
2034  December ==> Five weekends:  1
2035 ==> Boring year!
2036  August ==> Five weekends:  1
2037  May ==> Five weekends:  1
2038  January  October ==> Five weekends:  2
2039  July ==> Five weekends:  1
2040 ==> Boring year!
2041  March ==> Five weekends:  1
2042  August ==> Five weekends:  1
2043  May ==> Five weekends:  1
2044  January  July ==> Five weekends:  2
2045  December ==> Five weekends:  1
2046 ==> Boring year!
2047  March ==> Five weekends:  1
2048  May ==> Five weekends:  1
2049  January  October ==> Five weekends:  2
2050  July ==> Five weekends:  1
2051  December ==> Five weekends:  1
2052  March ==> Five weekends:  1
2053  August ==> Five weekends:  1
2054  May ==> Five weekends:  1
2055  January  October ==> Five weekends:  2
2056  December ==> Five weekends:  1
2057 ==> Boring year!
2058  March ==> Five weekends:  1
2059  August ==> Five weekends:  1
2060  October ==> Five weekends:  1
2061  July ==> Five weekends:  1
2062  December ==> Five weekends:  1
2063 ==> Boring year!
2064  August ==> Five weekends:  1
2065  May ==> Five weekends:  1
2066  January  October ==> Five weekends:  2
2067  July ==> Five weekends:  1
2068 ==> Boring year!
2069  March ==> Five weekends:  1
2070  August ==> Five weekends:  1
2071  May ==> Five weekends:  1
2072  January  July ==> Five weekends:  2
2073  December ==> Five weekends:  1
2074 ==> Boring year!
2075  March ==> Five weekends:  1
2076  May ==> Five weekends:  1
2077  January  October ==> Five weekends:  2
2078  July ==> Five weekends:  1
2079  December ==> Five weekends:  1
2080  March ==> Five weekends:  1
2081  August ==> Five weekends:  1
2082  May ==> Five weekends:  1
2083  January  October ==> Five weekends:  2
2084  December ==> Five weekends:  1
2085 ==> Boring year!
2086  March ==> Five weekends:  1
2087  August ==> Five weekends:  1
2088  October ==> Five weekends:  1
2089  July ==> Five weekends:  1
2090  December ==> Five weekends:  1
2091 ==> Boring year!
2092  August ==> Five weekends:  1
2093  May ==> Five weekends:  1
2094  January  October ==> Five weekends:  2
2095  July ==> Five weekends:  1
2096 ==> Boring year!
2097  March ==> Five weekends:  1
2098  August ==> Five weekends:  1
2099  May ==> Five weekends:  1
2100  January  October ==> Five weekends:  2
Total five weekends:  201
Total boring years:  29
Total years with multiple five weekends months:  29
}