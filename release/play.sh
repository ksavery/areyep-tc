#!/bin/bash
# AReyeP TC: Spear Resurrection and End of Destiny on the Wolf3D TC.
# Uses $UZDOOM if set, else the UZDoom AppImage next to this file (the Linux
# download), else uzdoom from PATH.
cd "$(dirname "$(readlink -f "$0")")" || exit 1
if [ -z "$UZDOOM" ] && [ -x ./UZDoom-x86_64.AppImage ]; then
	UZDOOM=./UZDoom-x86_64.AppImage
	# Without FUSE the AppImage can still run by unpacking itself on each start
	[ -e /dev/fuse ] || export APPIMAGE_EXTRACT_AND_RUN=1
fi
# OpenAL Soft's own PipeWire backend can crash as UZDoom quits, before it has
# saved its settings; its PulseAudio one (served by PipeWire too) doesn't
export ALSOFT_DRIVERS=${ALSOFT_DRIVERS:-pulse}
exec "${UZDOOM:-uzdoom}" -iwad Wolf3D-TC.ipk3 -file AReyeP.pk3 AReyeP-data.pk3 \
	VSWAP.SR GAMEMAPS.SR1 MAPHEAD.SR1 GAMEMAPS.SR2 MAPHEAD.SR2 \
	VSWAP.EOD GAMEMAPS.EOD MAPHEAD.EOD \
	VSWAP.WFD GAMEMAPS.WFD MAPHEAD.WFD -config areyep.ini "$@"
