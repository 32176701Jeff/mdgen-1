mutlis=("263_SER_1_r3")
for mutation in "${mutlis[@]}"; do
    vmd -dispdev text -e /mnt/hdd/jeff/mdgen-#1/bin/wrap/test.tcl -args \
    "/mnt/hdd/jeff/dataset/output/collagen/wt25000/data-0210/raw/$mutation/raw/$mutation.psf" \
    "/mnt/hdd/jeff/dataset/output/collagen/wt25000/data-0210/raw/$mutation/npt-out/$mutation.dcd" \
    "/mnt/hdd/jeff/dataset/output/collagen/wt25000/postprocess/$mutation.pdb" \
    "/mnt/hdd/jeff/dataset/output/collagen/wt25000/postprocess/$mutation.dcd"
done