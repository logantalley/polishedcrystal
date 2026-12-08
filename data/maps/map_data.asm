SECTION "Map Headers", ROMX

INCLUDE "data/maps/maps.asm"


SECTION "Map Attributes", ROMX

INCLUDE "data/maps/attributes.asm"
if DEF(YELLOW_MAPS)
INCLUDE "data/maps/yellow_attributes.asm"
endc


INCLUDE "data/maps/blocks.asm"
INCLUDE "data/maps/scripts.asm"
if DEF(YELLOW_MAPS)
INCLUDE "data/maps/yellow_blocks.asm"
INCLUDE "data/maps/yellow_scripts.asm"
endc
