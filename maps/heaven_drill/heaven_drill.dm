#if !defined(USING_MAP_DATUM)

	#include "heaven_drill-1.dmm"
	#include "heaven_drill-2.dmm"

	#include "heaven_drill_defines.dm"
	#include "heaven_drill_shuttles.dm"

	#define USING_MAP_DATUM /datum/map/heaven_drill

#elif !defined(MAP_OVERRIDE)

	#warn A map has already been included, ignoring heaven_drill

#endif
