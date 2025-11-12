# adjust charges
set             type 1 charge 0.4725 # Na
set             type 2 charge 1.4175 # B
set             type 3 charge 1.89 # Si
set             type 4 charge -0.945 # O
set             type 5 charge 0.945 # Ca

# ML-parameterized potential
pair_style      buck/coul/long 11.0 11.0
pair_coeff      * *     0.0             1.0     		0.0
pair_coeff      1 4     2774279.995     0.17    		0.0             # Na-O
pair_coeff      2 2     12287.5823    	0.352685761     0.0             # B-B 
pair_coeff      2 3     7787.547002     0.29    		0.0             # B-Si
pair_coeff      2 4     4420924.707     0.1249337423 	750.9560382     # B-O
pair_coeff      3 4     1160089.747     0.161   		1067.655354     # Si-O
pair_coeff      4 4     208071.224      0.265   		1962.277725     # O-O
pair_coeff      4 5     3589789.46      0.178   		974.5339388     # O-Ca

kspace_style    pppm 1.0e-5
neighbor        2.0 bin
neigh_modify    every 1 check yes
timestep        1.0
reset_timestep  0

