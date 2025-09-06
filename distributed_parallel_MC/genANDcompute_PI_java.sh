#!/bin/sh
# change generic parameters in Pi.java.GEN  
# and generates:
# Pi.java
# 
for NLOC in 10000 100000 1000000 2000000 4000000 8000000 16000000 200000 400000 800000 1600000
do 
echo $NLOC
    for NBWORKERS in {1..16}
    do  
	echo $NBWORKERS
	sed "s/TOTALCOUNT/${NLOC}/g" Pi.java.GEN | sed "s/NUMWORKERS/${NBWORKERS}/g" > Pi.java
	
	for i in {1..20}
	do
	    make run &> results/out_Pi_${NLOC}_${NBWORKERS}.dat
	    tail -1 results/out_Pi_${NLOC}_${NBWORKERS}.dat >> results/resPiMC.txt
	done
    done
done