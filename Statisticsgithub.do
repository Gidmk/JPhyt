clear
import excel using "Data", sheet("Numeric") firstrow allstring
local nrecs = _N
putexcel set "Statistics", replace
quietly putexcel A1 = "Name"
quietly putexcel B1 = "t-stat"
quietly putexcel C1 = "df"
quietly putexcel D1 = "p-val"
quietly putexcel E1 = "reported p-val"
quietly putexcel F1 = "studynum"
quietly putexcel G1 = "sdtest"
forvalues ii = 1/`nrecs' {
  local jj = `ii' + 1
  local tstring1 = n1[`ii'] + " " + m1[`ii'] + " " + sd1[`ii'] 
  local tstring2 = n2[`ii'] + " " + m2[`ii'] + " " + sd2[`ii'] 
  local tstring3 = n1[`ii'] + " . " + sd1[`ii']
  local tstring4 = n2[`ii'] + " . " + sd2[`ii']
  quietly ttesti `tstring1' `tstring2'
  quietly putexcel A`jj' = varname[`ii']
  quietly putexcel B`jj' = `r(t)'
  quietly putexcel C`jj' = `r(df_t)'
  quietly putexcel D`jj' = `r(p)' 
  quietly putexcel E`jj' = repp[`ii']
  quietly putexcel F`jj' = study[`ii']
  quietly sdtesti `tstring3' `tstring4'
  quietly putexcel G`jj' = `r(p)'
}
