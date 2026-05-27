///Simulations to look at the expected number of randomized participants in either block-randomized or 1:1 randomized studies. 
/// The final simulation looks at the expected number of withdrawals given an assumed random number of withdrawals per group.

clear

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
	
	
	
	
	gen observed = binomialp(n, grp1, 0.5)
	gen exp1 = binomialp(n, round(n/2), 0.5)
	gen exp2 = binomialp(n, round(n/2)+1, 0.5)
	gen exp3 = binomialp(n, round(n/2)+2, 0.5)
	gen exp4 = binomialp(n, round(n/2)+3, 0.5)
	gen exp5 = binomialp(n, round(n/2)+4, 0.5)
	gen exp6 = binomialp(n, round(n/2)+5, 0.5)
	gen exp7 = binomialp(n, round(n/2)+6, 0.5)
	gen exp8 = 1-(exp1+exp2+exp3+exp4+exp5+exp6+exp7)
	
	

clear

use "file3"


save "file3", replace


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
	
	
clear

use "file7"


save "file7", replace


forvalues x = 1(1)100 {
	use "file6"
	
	gen grp1 = rbinomial(ntot, 0.5)
	gen grp2 = ntot-grp1
	gen drop1 = rbinomial(grp1, withdrawal)
	gen drop2 = rbinomial(ntot, withdrawal)
	gen diff = abs(drop1-drop2)

	
	
	save "file6", replace
	
	use "file7", replace
	
	append using "file6"
	
	save "file7", replace
	
	clear
	
	}
	
	use "file7"
