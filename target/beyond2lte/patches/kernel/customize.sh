# Galaxy S10+ (beyond2lte) kernel: boot.img/dtb.img/dtbo.img built locally from
# HAIN0217/oneui9-exynos9820-kernel-bakasu (branch beyond) with `./build.sh -m beyond2lte`.
KERNEL_OUT="${BEYOND2_KERNEL_OUT:-$HOME/kernel/exynos9820/build/out/beyond2lte}"

LOG_STEP_IN "- Adding beyond2lte kernel ($KERNEL_OUT)"
for IMG in boot.img dtb.img dtbo.img; do
    [ -s "$KERNEL_OUT/$IMG" ] || { ABORT "Missing $KERNEL_OUT/$IMG (build the kernel first)"; return 1; }
done
if [ "$(wc -c < "$KERNEL_OUT/boot.img")" -gt "$TARGET_BOOT_PARTITION_SIZE" ]; then
    ABORT "boot.img exceeds the target boot partition size"
fi
if [ "$(wc -c < "$KERNEL_OUT/dtbo.img")" -gt "$TARGET_DTBO_PARTITION_SIZE" ]; then
    ABORT "dtbo.img exceeds the target DTBO partition size"
fi
mkdir -p "$WORK_DIR/kernel"
EVAL "cp -a \"$KERNEL_OUT/boot.img\" \"$WORK_DIR/kernel/boot.img\"" || return 1
EVAL "cp -a \"$KERNEL_OUT/dtb.img\" \"$WORK_DIR/kernel/dt.img\"" || return 1
EVAL "cp -a \"$KERNEL_OUT/dtbo.img\" \"$WORK_DIR/kernel/dtbo.img\"" || return 1

unset KERNEL_OUT IMG
LOG_STEP_OUT