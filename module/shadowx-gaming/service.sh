#!/system/bin/sh
# Multitasking: LZ4 ZRAM sized to 75% of RAM, set up once after boot.
# Sizes are handled in MB because the shell only has 32-bit arithmetic.
MODDIR=${0%/*}
Z=/sys/block/zram0
DEV=/dev/block/zram0

until [ "$(getprop sys.boot_completed)" = "1" ]; do sleep 5; done
sleep 30

exec > "$MODDIR/log.txt" 2>&1
[ -e "$Z/disksize" ] || { echo "no zram0, nothing done"; exit 0; }

ram_mb=$(awk '/MemTotal/ {printf "%d", $2/1024}' /proc/meminfo)
cur_mb=$(awk '{printf "%d", $1/1048576}' $Z/disksize)
alg=$(sed 's/.*\[\(.*\)\].*/\1/' $Z/comp_algorithm)
want_mb=$((ram_mb * 3 / 4))
[ "$cur_mb" -gt "$want_mb" ] && want_mb=$cur_mb
echo "ram=${ram_mb}M zram=${cur_mb}M alg=$alg target=${want_mb}M lz4"

if [ "$cur_mb" -lt "$want_mb" ] || [ "$alg" != "lz4" ]; then
    if grep -q zram0 /proc/swaps && ! swapoff $DEV; then
        echo "swapoff failed, zram left as it was"
    else
        echo 1 > $Z/reset
        echo lz4 > $Z/comp_algorithm
        echo "${want_mb}M" > $Z/disksize || echo "${cur_mb}M" > $Z/disksize
        mkswap $DEV && swapon $DEV || echo "could not turn zram back on, reboot"
    fi
fi

echo 100 > /proc/sys/vm/swappiness
echo 0 > /proc/sys/vm/page-cluster
cat /proc/swaps
