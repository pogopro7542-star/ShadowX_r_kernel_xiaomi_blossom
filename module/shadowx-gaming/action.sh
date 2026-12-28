#!/system/bin/sh
# Gaming mode on/off. The state lives in /dev, so a reboot always turns it off.
STATE=/dev/shadowx_gaming
GPU=/sys/kernel/ged/hal/custom_boost_gpu_freq
DDR=/proc/perfmgr/boost_ctrl/dram_ctrl/ddr

put() {
    if [ -e "$2" ] && echo "$1" > "$2"; then echo "  ok      $2 = $1"; else echo "  skipped $2"; fi
}

if [ -d $STATE ]; then
    echo "Gaming mode OFF"
    put 99 $GPU     # 99 is clamped to the lowest step, so no floor
    put -1 $DDR
    for p in /sys/devices/system/cpu/cpufreq/policy*; do
        saved=$STATE/${p##*/}
        [ -f "$saved" ] && put "$(cat "$saved")" $p/scaling_governor
    done
    rm -rf $STATE
else
    echo "Gaming mode ON"
    mkdir $STATE
    put 0 $GPU      # GPU stays on its top step
    put 0 $DDR      # RAM stays on its top speed
    for p in /sys/devices/system/cpu/cpufreq/policy*; do
        cat $p/scaling_governor > $STATE/${p##*/}
        put performance $p/scaling_governor
    done
fi
