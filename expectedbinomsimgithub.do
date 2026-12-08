///Simulations to look at the expected number of randomized participants in either block-randomized or 1:1 randomized studies. 
/// The final simulation looks at the expected number of withdrawals given an assumed random number of withdrawals per group.

clear

set seed 2432598

use "file1"

save "file1", replace

forvalues x = 1(1)100 {
	set obs 100

	gen n = round(rnormal(50, 5))
	gen grp1 = rbinomial(n, 0.5)
	gen grp2 = n-grp1
	gen diff = abs(grp1-grp2)
	
	tab diff, matcell(mat1) matrow(mat2)
	
	save "file2", replace
	
	use "file1"
	
	append using "file2"
	
	save "file1", replace
	
	clear
	
	}
	
	use "file1"
	
	
	
	
	gen exp0 = cond(mod(n,2)==0, binomialp(n, n/2, 0.5), 0)
	forvalues d = 1/6 {
		gen exp`d' = cond(mod(n+`d',2)==0, 2*binomialp(n, (n+`d')/2, 0.5), 0)
	}
	egen exp_sum = rowtotal(exp0-exp6)
	gen exp7plus = 1 - exp_sum   // probability of a difference of 7 or more
	drop exp_sum

	

clear

use "file3"


save "file3", replace
use "file4", clear
local ntrials = _N
local reps = ceil(7300/`ntrials')   // FIX: enough repeats to reach the 7,300 trials in the paper (original 20(1)100 gave 81 x trials)
clear

forvalues x = 20(1)100 {
	use "file4"
	
	gen grp1 = rbinomial(ntot, 0.5)
	gen grp2 = ntot-grp1
	gen diff = abs(grp1-grp2)

	
	
	save "file5", replace
	
	use "file3"
	
	append using "file5"
	
	save "file3", replace
	
	clear
	
	}
	
	use "file3"
	keep in 1/7300
	
clear

use "file7"


save "file7", replace


forvalues x = 1(1)100 {
	use "file6"
	
	gen grp1 = rbinomial(ntot, 0.5)
	gen grp2 = ntot-grp1
	gen drop1 = rbinomial(grp1, withdrawal)
	gen drop2 = rbinomial(grp2, withdrawal)
	gen diff = abs(drop1-drop2)

	
	
	save "file8", replace
	
	use "file7", clear
	
	append using "file8"
	
	save "file7", replace
	
	clear
	
	}
	
	use "file7"
