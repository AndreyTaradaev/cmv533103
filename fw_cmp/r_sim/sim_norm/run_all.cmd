@echo off
cd /d D:\Users\andrey\Documents\Arduino\avrdudeprog33\12\fw_cmp\r_sim\sim_norm
echo === START %DATE% %TIME% === > run_all.log
python -u p19_R_vs_recon.py 200 1000 >> run_all.log 2>&1
echo === P19 DONE %DATE% %TIME% === >> run_all.log
python -u p32_acc_sums.py 220 >> run_all.log 2>&1
echo === P32 DONE %DATE% %TIME% === >> run_all.log
python -u p27_analyze_p19.py >> run_all.log 2>&1
echo === P27 DONE %DATE% %TIME% === >> run_all.log
