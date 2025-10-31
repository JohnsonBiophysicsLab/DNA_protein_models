#!/bin/bash
#### load and unload modules you may need

module load gsl 


current_dir=`pwd`

for i in {0..47}
do
    rm -rf nerdss_output/$i
    mkdir -p nerdss_output/$i
    cp ./fixCoordinates.pdb nerdss_output/$i
    cp ./parms.inp nerdss_output/$i
    cp ./N.mol nerdss_output/$i
    cp ./P.mol nerdss_output/$i
    cp ./S.mol nerdss_output/$i
    cp ./nuc.mol nerdss_output/$i
    cd ./nerdss_output/$i
    cp "<nerdss executable>" ./nerdss
    ./nerdss -f parms.inp -c fixCoordinates.pdb > OUTPUT &
    cd $current_dir
done
wait
# done