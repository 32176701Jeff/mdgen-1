# ===== 從 shell 讀入 =====
set psf_path [lindex $argv 0]
set dcd_path [lindex $argv 1]
set out_pdb  [lindex $argv 2]
set out_dcd  [lindex $argv 3]

# ===== 載入 =====
mol new $psf_path
mol addfile $dcd_path waitfor all

package require pbctools

set sel [atomselect top "protein"]

# ===== PBC 處理 =====
pbc center -sel "protein" -all
pbc unwrap -sel "protein" -all

# ===== 寫 protein-only DCD =====
animate write dcd "$out_dcd" sel $sel waitfor all

# ===== 寫 protein-only PDB =====
$sel frame 0
$sel writepdb "$out_pdb"

exit
