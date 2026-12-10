#!/system/bin/sh

set -e

# INFO: This script gets moved to /data/adb/service.d/kcore.sh

# INFO: This script is utilized so that when KCore is disabled, it still can clean up its
#         module.prop, making it not have traces of its old status.

MODDIR=/data/adb/pmods/kcore

# INFO: If no disable file is present, ignore
if [ ! -f "$MODDIR/disable" ]; then
  exit 0
fi

# INFO: Resets KCore's module.prop to its default state which is saved upon installation.
cp "$MODDIR/module.prop.bak" "$MODDIR/module.prop"

exit 0
