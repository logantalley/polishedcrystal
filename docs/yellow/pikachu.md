# Yellow's Pikachu on Polished Crystal: design

## PC's overworld object system (what we build on)

- `wMapObjects` (`ram/wramx.asm`): `NUM_OBJECTS` = 21 `map_object`s. Slot 0 is the
  player; slots 1..N are the map's `object_event`s, copied on map load
  (`LoadMapAttributes` -> `CopyMapObjectHeaders`, which zeroes the sprite of every
  unused slot). The largest Yellow map has 14 object events, so **slot 20 is always
  free**; `tests/test_yellow_pikachu.py` checks this stays true.
- `wObjectStructs`: `NUM_OBJECT_STRUCTS` = 13 live `object_struct`s (slot 0 = player).
  A map object gets a struct when it is on screen (`CopyObjectStruct`, from
  `InitializeVisibleSprites` / `CheckObjectEnteringVisibleRange` / `appear`).
  Sprite tiles are loaded per struct slot (`GetSpriteVTile`), so a struct spawned
  mid-map shows correctly. If all 12 NPC structs are in use, no new struct is given
  (Pikachu then simply is not shown until one frees up).
- `wObjectMasks`: per map object, nonzero = hidden.
- Movement: each struct has a movement function (`SPRITEMOVEDATA_*` ->
  `SPRITEMOVEFN_*`, `engine/overworld/map_objects.asm`). Player steps (D-pad,
  `applymovement PLAYER`, being led by `follow`) all go through
  `DoMovementFunction` (`engine/overworld/movement.asm`), which first calls
  `ApplyMovementToFollower`.
- PC's `follow`/`stopfollow` use one leader/follower pair
  (`wObjectFollow_Leader/Follower`, `wFollowMovementQueue`): the follower runs the
  leader's previous step, so it trails one tile behind. Scripts (Oak, the museum guy)
  use that pair, so Pikachu must **not** take it.
- Map connections keep only structs whose map object reappears at the same place
  (`ReassociateMapObjectsOrDelete`); everything else is deleted. Warps clear all
  structs. Battles leave WRAM structs alone (`MAPSETUP_RELOADMAP`). Continue restores
  structs from the save.

## Follower design

- **Sprite:** `SPRITE_PIKACHU`, Yellow's `gfx/sprites/pikachu.png` (same 16x96
  walking layout as PC's sprites), recoloured to PC's NPC palette layout and drawn with
  the yellow NPC palette.
- **Slot:** map object 20 (`PIKACHU_FOLLOWER_MAPOBJ`), movement
  `SPRITEMOVEDATA_PIKACHU` (new `SPRITEMOVEFN_PIKACHU`).
- **Its own queue:** `wPikachuQueue` (not saved). `ApplyMovementToFollower` gets one
  hook: every step byte the player executes is also queued for Pikachu. Pikachu pops
  the oldest byte, so it walks the player's path one tile behind, including jumps over
  ledges, slides, spinners and scripted player movements. It moves with collision
  off (the path is one the player already walked). The player may walk onto Pikachu
  (`.CheckNPC` in `player_movement.asm` ignores it); they swap tiles.
- **Sync** (`PikachuFollower_Sync`, called from `PlayerEvents` whenever no script
  runs and the player is between steps): computes "should follow" and spawns or
  despawns. Should follow = `EVENT_PIKACHU_OUT_OF_BALL` set, not
  `EVENT_PIKACHU_HIDDEN` (scripts may set it for scenes), player state is walking/
  running (not bike, surf, Cycling Road), and the starter Pikachu (species PIKACHU,
  player's OT ID and name) is in the party with HP > 0. Boxing, fainting, trading
  or depositing it therefore make it vanish at the next idle frame; healing or
  withdrawing it makes it reappear.
- **Spawning:** after a warp/door/stairs/fly/elevator/fall Pikachu spawns on the
  player's tile, hidden, and pops out on the player's first step (what Yellow does
  for doors). After a map connection it spawns one tile behind the player. After
  a battle the struct is still there; on Continue the WRAM state is stale, so the
  struct from the save is dropped and respawned.
- **Queue overflow / desync** (e.g. a script moves the player while Pikachu is
  frozen): the queue is 8 bytes; on overflow Pikachu is reset to the player's tile.
  `applymovement PLAYER` unfreezes Pikachu like PC's follower.
- **Talking:** `TryObjectEvent` routes A on slot 20 (while the follower is active)
  to `PikachuTalkScript` (a far script), which shows a reaction by happiness and mood.

## Happiness and mood

- Yellow's `wPikachuHappiness` maps to the starter's own PC happiness byte
  (`MON_HAPPINESS`); PC's `ChangeHappiness` hooks (level up, vitamins, battle items,
  fainting, gym battles, haircuts, massages) already move it. Yellow-only events
  (Pikachu-specific: Poké Ball refusal, talking, Pokécenter) adjust it via
  `special PikachuHappinessEvent`-style helpers.
- Yellow's `wPikachuMood` ($80 = neutral) is a new byte in a reserved save padding
  byte (no save-layout change).

## Emotions

- Yellow's 33 emotion scripts pick one of the 40x40 portraits (`gfx/pikachu/`) plus a
  cry. In PC the reaction is shown as a portrait in a text-box window when you talk to
  Pikachu; `showemote` bubbles are reused over the follower.

## Scope notes

- Surfing Pikachu minigame: out of scope.
- PCM cries: see the status section below.
