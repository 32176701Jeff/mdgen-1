# --- PyMOL Rendering Script (Cartoon Rainbow) ---

# 1. 載入 PDB 檔案
load /mnt/hdd/jeff/dataset/output/collagen/wt25000/data-0214-m5/raw/107_SER_1/raw/107_SER_1.pdb, mol1

# 2. 設定視覺樣式 (改成肉感十足的 Cartoon)
hide everything
show cartoon, mol1

# 3. 調整 Cartoon 的厚度與圓潤度 (讓它看起來「肉一點」)
set cartoon_sampling, 14
set cartoon_loop_radius, 0.4
set cartoon_tube_radius, 0.6
set cartoon_rect_width, 0.8
set cartoon_rect_thickness, 0.5

# 4. 染色：使用彩虹色漸層 (N端到C端)
spectrum count, rainbow, mol1

# 5. 設定背景透明 (關鍵)
bg_color white
set ray_opaque_background, off

# 6. 光影美化 (Ray Tracing 設定)
set ray_shadow, on
set antialias, 2
set ambient, 0.4
set direct, 0.6
set ray_trace_mode, 1  # 增加一點點邊緣線條感，會更清晰

# 7. 調整視角
orient
zoom all, 2

# 8. 執行渲染並輸出 PNG (1920x1080)
ray 1920, 1080
png /mnt/hdd/jeff/dataset/output/collagen/temp/analysis/aaa.png

# 9. 退出
quit