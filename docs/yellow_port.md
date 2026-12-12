# Yellow on Crystal

Port of Pokémon Yellow (source: the GBC-colorized pokeyellow fork,
`logantalley/pokeyellow`) into the Polished Crystal engine, with all Johto
content removed. Each milestone goes through the Negative Nancy Loop
(`.nnl/`: Actor → Doomsayer → Judge → Critic, ≤3 iterations).

Importers live in `tools/yellow/` and read a pokeyellow checkout:

```bash
tools/yellow/import_maps.py ../pokeyellow .      # maps + tilesets (with variants)
tools/yellow/import_tilesets.py ../pokeyellow .  # tilesets only, same output
```

`make` builds the Yellow maps (~400 KB free since M3). No emulator runs in
CI, so runtime checks are manual.

## Milestones

1. **Tilesets** (done). `import_tilesets.py` converts Yellow's 25 tilesets to
   `TILESET_YELLOW_*` (appended after Crystal's, so they skip roof loading):
   tiles from `gfx/tilesets/*.png`, blocks from `gfx/blocksets/*.bst`,
   per-tile palettes from `data/gbc/map_palette_assignments.asm` (slot order
   matches PC's `PAL_BG_*`), collision from the bottom-left tile of each
   quadrant (passable list, doors, warps, counters, bookshelves, ledges,
   grass, water/shore, warp pads, holes). Tiles past $5f become PC's blank
   `$7f`. Water/flower animate with the Kanto tile animations.
   Deferred to map import: warp carpets (map-specific in Gen 1), cut trees
   (objects in PC), spinner tiles, tile-pair elevation collisions, Yellow's
   per-tileset palette sets and town roof colors.
   Indoor exit mats are `WARP_CARPET_DOWN`, other warps `LADDER`, outdoor
   doors (Overworld, Plateau, Forest) `DOOR`; shore tiles use the new
   `COLL_SHORE_WATER` (surfable, no encounters); Cut works on overworld
   grass via generated `CutGrassBlockPointers` rows.
2. **Maps** (done). `import_maps.py` turns Yellow's 223 maps
   (one unused copy skipped) into PC maps: one PC map group per
   Yellow indoor group (towns join theirs, lone routes share `ROUTES`),
   blocks (`maps/*.ablk`, identical maps shared), connections, border,
   music, landmarks, signs and objects (placeholder "TODO" text; the Yellow
   text/trainer/item ids are kept as comments). Warps are regenerated into
   `data/maps/yellow_warps/` every run; `maps/<Map>.asm` (other events, M4
   scripts) is only written when missing (`--force` overwrites). `LAST_MAP`
   exits resolve statically to the outdoor map leading in; scripted (elevator)
   or unresolved exits use PC's `-1` back-warp. Per-map collision becomes block
   variants (`data/tilesets/yellow_variants.json`, checked against Yellow's
   block counts): warp carpets from Gen 1's edge / facing-tile rules (incl. the
   SS Anne bow), inert warp tiles away from warps, spinner paths
   (`SPIN_*`/`STOP_SPIN`), cross-block elevation walls; cut trees become
   `cuttree_event`s. Left for later:
   - M4: toggleable (hidden) objects, hidden events, trainers, items, static
     Pokémon species (Pidgey/Nidorino stand-ins until M4i), elevator floors,
     Lorelei's door carpet once opened, Seafoam B3F/B4F current warps (on
     water: no PC warp collision), Escape Rope/Dig/Fly rules for Gen 1
     dungeons (buildings are `INDOOR`, forests `ROUTE`), Snorlax placement.
   - M7: music and sprite choices (roofs: M7c).
   - Unreachable Gen 1 warps (paired gate cells, "inaccessible") only warn.
3. **Cut Johto** (M3a done). PC's maps are gone; Yellow's are the only maps,
   unprefixed (tilesets stay `TILESET_YELLOW_*`), so PC's Kanto references
   resolve to them. New game: `SPAWN_HOME` = Red's house 2F. Spawn/fly
   tables are Kanto-only (PC's Route 4/10 fly points kept); entering a spawn
   point's map marks it visited (Gen 1), replacing PC's per-map
   `setflag ENGINE_FLYPOINT_*`. Map-keyed engine cases for Johto/Orange are
   gone; ghost battles key off the Pokémon Tower group. Wild/scene/fish/tree/
   radio tables are pruned to surviving maps (M6 replaces wild data). SRAM
   padding pins the checksum offsets; old PC saves are not compatible.
   M3b removed PC tilesets (only `TILESET_YELLOW_*` remain), map-group
   roofs and the ROM0 roof-skip loader, palette swaps (M7 redoes palettes),
   Johto/Orange/swarm wild tables (one shared empty table keeps the dex
   region tabs working), the Johto phone (callers, gossip, hangups, texts),
   Battle Tower/Factory entry points, Hidden Grotto, roamer, Unown, Magnet
   Train, Odd Egg and other Johto specials/std scripts (~635 KB free). Dead
   code was found with a label-reference pass checked by the build; it only
   cuts a block that follows an unconditional code exit, since data may be
   indexed by offset. Kept, inert: the flag-gated Bug Contest engine (a stray
   timer aborts the contest), Battle Tower battle/RAM code reached from the
   battle engine, the whole Pokégear (phone, radio, maps; unreachable since
   M7b gives a Town Map item instead), dex region tabs, overcast
   stubs, roamer RAM, Johto landmarks, flags/events/scene vars (M4), fossil
   revival scripts (M4: Cinnabar Lab).
   NNL fixes: Gen 1 HM badges and obedience caps, whiteout to Yellow Centers
   (+ Indigo lobby), fly map always has Pallet; Route 4/10 are whiteout
   spawns, not fly points. Until M6 there are no wild encounters at all
   (grass, surf, fishing, Rock Smash; PC's post-game Kanto levels would hit
   Route 1), so the Safari Zone is empty. Left for M4: blackout set on
   entering a Center rather than at the nurse (Celadon Hotel counts), Flash
   needs no badge, fly cursor starts at Pallet in PC's town order.
4. **Story scripts**: Yellow events, text and trainers on PC's script engine
   (Pikachu starter, Oak's lab, rival, gyms, Team Rocket, Elite Four).
   M4a (done): `import_text.py` copies Yellow's plain NPC/sign texts
   (`text_far` + `text_end`, not shown by any script) into the maps, verbatim
   all-caps (`#` -> `POKé`, `;` -> `:`); nurses become `pc_nurse_event`; the
   rest point at a per-map `.Todo` (trainers, items, marts, `text_asm`,
   cutscene lines). Maps regenerate while their first line is the EDITABLE
   marker; delete it before hand-editing a map (`--force` overwrites anyway).
   The heal machine's balls are placed on Yellow's machine (no emulator check).
   M4c (done): `constants/event_flags.asm` keeps only PC flags still used,
   then generated `yellow_event_flags.asm`: Yellow's events (by name; Yellow's
   numbers and `const_skip`s are not kept) and `EVENT_HIDE_<toggle>` per
   toggleable object (set = hidden; Yellow ShowObject/HideObject become
   `clearevent`/`setevent` or `appear`/`disappear`). NUM_EVENTS is unchanged.
   New games set only Yellow's initially-OFF toggles. `EVENT_BEAT_ELITE_FOUR`
   is set entering the Hall of Fame (Yellow's own League flags are reset
   there); the Wonder Trade GS Ball Pichu is given once. For hand ports:
   Yellow bit math breaks (`EVENT_PASSED_EARTHBADGE_CHECK + 1`,
   trainer-header bit asserts,
   `INDIGO_PLATEAU_EVENTS_START/END` and other `SetEventRange`s must be
   rewritten by name); legendaries respawn via PC's flags, not
   `EVENT_HIDE_<mon>`; `EVENT_BEAT_LEAF` (New Game+) is never set.
   M4b (opening, part 1): hand-written `maps/PalletTown.asm` and
   `maps/OaksLab.asm`. Oak stops the player at the north exit and catches
   Pikachu in PC's catch tutorial (M7e: `Prof.Oak`, Yellow's Oak backpic
   scaled to 6x6, Prof. Oak palette, picked by `check_oak_catch_demo` on Pallet
   Town;
   the tutorial skips the party check, so an empty party works; the catch
   can't fail as `EVENT_INITIAL_CATCH_TRAINING` is still clear; it may be
   shiny, and PC's music and normal cry stand in for Yellow's); the player
   follows Oak to the lab; the
   rival snatches the Eevee ball; Oak gives Pikachu (no Light Ball, PC's
   nickname prompt); rival battle `RIVAL0, 1` (Eevee L5, can lose; Blue's pic,
   Gen 1 trainer DVs; a loss sets `EVENT_LOST_TO_RIVAL_IN_OAKS_LAB` for M6's
   rival starter). Not yet: Pikachu leaving its ball (M5). Scene vars:
   `wMapSceneVars` keeps PC's used ones, then Yellow's (`w<Map>SceneID`),
   padded to the old size.
   M4b part 2: Viridian Mart gives Oak's Parcel (PC's Mystery Egg key item,
   renamed; PC's mail icon) and sells Yellow's stock; delivering it plays the
   rival/Pokédex scene. Oak rates the dex (PC's `ProfOaksPCBoot`, PC
   thresholds) once 2 are owned or the balls were given. Route 22: first rival
   battle (`RIVAL0, 2`), then Oak gives 5 Poké Balls. Viridian City: the
   grumpy old man, the catch demo on PC's catch tutorial (`Old Man`; M7d:
   Yellow's old man backpic scaled to 6x6, Elder palette, male bag; the first
   demo's ball always fails, via catch rate 0 in `GetPokeBallWobble`), the
   re-demo, the gym lock (7 badges). M6: the fisher's TM42, the 2nd Route 22
   battle, the rival's evolved Eevee (lost
   lab → Vaporeon, else beat Route 22 #1 → Jolteon, else Flareon).
   M4b part 3: Mom heals; Daisy gives the Town Map (M7b: PC's unused Old
   Sea Map key item, opening PC's town map screen, always all of Kanto; the
   Pokégear is unreachable), then walks; Red's TV.
   The importer also reads text behind trivial `farcall` print routines and
   maps Mart/Pokémon Center signs to PC's `martsign`/`pokecentersign`.
   M4d trainers: `import_trainers.py` (run by `import_maps.py`) maps each
   Yellow class to one PC class (`CLASSES`; PC display names renamed where
   Yellow differs: Jr.Trainer, Gambler, Cue Ball, Rocker, Channeler,
   Cooltrainer) and replaces its parties with Yellow's, numbered as in Yellow
   (`data/trainers/yellow/`). Ordinary trainers become `generictrainer` objects
   with Yellow's sight, flag and texts; E4, rival and Rocket-boss Giovanni stay
   scripted by hand. Unnamed trainers print as their class only. Parties with
   Yellow special moves list Gen 1 level-up moves, PC-removed moves mapped by
   `MOVES`. RIVAL0-2 use Blue's pic and Gen 1 DVs, no final-mon lines; RIVAL2
   (Yellow's champion) plays champion music. PC's Armored Mewtwo (GIOVANNI 1)
   is gone. Koga is a Kanto Leader; Lance (PC's CHAMPION class), Lorelei and
   Agatha are Elite Four. Music as in Yellow: Lance gym-leader, other E4 plain
   trainer, Giovanni gym-leader in his gym (party 3), else Rocket (Yellow:
   plain). M6: other classes' DVs/EVs and AI are still PC's; Jessie & James are
   GRUNTM 42-45 (PC's JESSIE_JAMES class unused); `import_maps.py` regenerates
   `data/trainers/yellow/` every run, so tune parties via the importer.
   M4e gyms: `import_gyms.py` (`GYMS`) generates each leader as one
   `gym_leader` macro call (`macros/scripts/yellow.asm`: battle, badge, TM,
   Yellow's texts; `Won` beats the gym's trainers and sets per-gym events),
   Giovanni's farewell fade, and the guides (Pewter's yes/no; Pikachu's line
   in M5). PC lacks five Yellow TMs, so Brock gives Sandstorm, Misty Water Pulse
   (her TM11 text renamed), Erika Giga Drain, Sabrina Calm Mind, Giovanni Stone
   Edge: none is a Yellow TM, and only Misty's gets an explanation. Brock's
   "Wait! Take this" and TM tutorial are gone; badge texts still promise
   Gen 1 stat boosts PC lacks. Later in M4: Cinnabar's quiz doors
   and trainers, Surge's trash cans, Viridian's spinners and item.
   M4f hidden events: `import_hidden.py` turns Yellow's hidden events into bg
   events: items (generated `EVENT_<MAP>_HIDDEN_<ITEM>` flags), gym statues
   (`gym_statue` macro), Pokémon Center PCs (face up), Red's PC, magazines,
   trash and bookcases (PC std scripts, PC's wording; other shelves use bookshelf
   collision). Red's PC menu is Yellow's: items, log off.
   Hand-edited maps got theirs by hand (Oak's posters/e-mail, Blue's shelves,
   Viridian's Potion). Plain text routines (a far text, maybe face-up, a
   Pokémon pic or cry) and bench guys (Yellow's table; Saffron's by Silph
   event) are resolved from Yellow's engine, pic and text in Yellow's order;
   fossils show the living Pokémon until M7, and the TM pamphlet keeps Yellow's
   Gen 1 TM/HM counts. Skipped with a warning, later
   in M4: school blackboard and notebook, link cable help, Bill's PC, cable
   club, Mansion switches, Surge's cans, Cinnabar quiz, Game Corner slots and
   coins.
   M4h items: `import_items.py` is the one Yellow→PC item table (renames, key
   items, TMs) for item balls, hidden items and gym TMs. Its 108 item balls use
   PC's item/TM/key-item ball objects with Yellow's hide flags. PC lacks 30 of
   Yellow's TM moves; each becomes a distinct PC TM no Yellow source gives
   (`TMS`; TM texts naming Yellow numbers stay). Silph Scope, Secret Key and
   Gold Teeth replace PC's SilphScope2, Basement Key and Lost Item
   (M7f: Silph Scope and Secret Key keep their icons; Gold Teeth drawn new).
   PC's unused marts still list substitute TMs: M6 replaces them.
   M4i static Pokémon: objects with a species and level (Power Plant Voltorbs
   and Electrodes, Zapdos, Articuno, Moltres, Mewtwo) get a `static_mon` script:
   Yellow's battle text (legendaries cry in it), a wild battle (escape allowed;
   PC's legendary music), then its beaten flag and gone unless the player lost.
   Legendaries show their own icon; pets cry and show as their own species. Item
   ball sprites use PC's item ball palette.
   Cerulean's Electrode is later in M4.
   M4j gifts: balls run `gift_mon`: Celadon's Eevee (`import_maps.GIFTS`) and the
   Dojo's Hitmonlee or Hitmonchan (picture, cry, yes/no; one only). Full storage
   leaves the ball; viewing one marks it seen. Unlike Yellow, the picture is not
   a Pokédex entry (M7). FightingDojo is hand-edited: the Karate Master stops
   you at (4,3) until beaten (scene var), then offers the gifts.
   M4k Snorlax: PC's unused SquirtBottle is the Poké Flute (M7f: a drawn flute
   icon). Bag use
   plays Yellow's "catchy tune"; Snorlax (`snorlax` macro) needs it in the bag
   and is woken by talking to it, not by using the flute beside it. Losing keeps
   it in place (Yellow's is gone for good). In battle the flute is unusable (M6:
   wake sleeping Pokémon).
   M4l item gifts: `import_text.item_gift` recognises Yellow's plain
   offer/GiveItem/after NPC, also behind a farcall (Mr. Fuji's flute, the three
   rods, Coin Case, Route 1 Potion, TM/HM givers, Silph president) and
   `gift_item` replays it with PC's give commands, which print PC's own
   "received" and "Bag is full" texts. Viridian's TM42 fisher is hand-written the
   same way. Substitute TMs' texts still describe Yellow's move (Softboiled,
   Metronome, Selfdestruct, Dream Eater, Counter, …): M6. Gifts with extra logic
   (Copycat, fossils, …) are later in M4. Got
   events are set only once given, so a full Bag can retry (Yellow's Route 1
   Potion is lost).
   M4m Pokémon Tower (hand-edited 6F/7F): on 6F, Cubone's mother blocks (10,16)
   as an unidentified ghost (PC's BATTLETYPE_GHOST; the Silph Scope reveals her)
   until beaten; fleeing steps you back, and balls fail on her as in Yellow. On 7F
   the reusable `jessie_james` macro (coord events until its done scene, GRUNTM 44,
   PC's Jessie & James music) battles you, then Mr. Fuji thanks you, sets the
   rescue events and warps you home, where he gives the Poké Flute.
   M4n Mt. Moon B2F (hand-edited): the Super Nerd is a sight-1 trainer (standing
   in for Yellow's coord stop at (13,8)); each fossil is a yes/no gift, after
   which he walks to and takes the other. Jessie & James stop you at (3,5)
   (`jessie_james` walks left; GRUNTM 42); `hide_jessie_james` re-hides them
   after a loss, as Yellow does. Not ported: the no-wild-battles zone around the
   fossils (M6) and Pikachu's step aside there (M5). "Stop right there!" follows
   the player's step up rather than preceding it.
   M4o Rocket Hideout B4F (hand-edited): Jessie & James stop you at (24/25,14)
   (GRUNTM 43, re-hidden after a loss); the Rocket drops the Lift Key when
   beaten; Giovanni battles, leaves, and reveals the Silph Scope.
   M4p Silph Co Card Key doors (generated, `tools/yellow/import_doors.py`): each
   floor's gate callback becomes a MAPCALLBACK_TILES `card_key_lock` per door and
   BGEVENT_IFNOTSET `card_key_door` bg events on the door steps (found from the
   locked block's tiles, as Gen 1 reads the tile in front of the player).
   M4q Silph Co 11F (hand-edited): Jessie & James come up to the player at
   (1-3,3) along Yellow's three paths (`jessie_james` now also takes movement
   labels and a player facing; GRUNTM 45). Then (scene chain, as the hall comes
   first) Giovanni walks down to the boardroom door and battles (GIOVANNI 2). Winning
   runs Yellow's Team Rocket leaves list (`event_range` over consecutive hide
   flags in Saffron and Silph Co) and shows the 1F receptionist.
   Yellow's coord index swaps its two cases on Silph 7F and 11F (the 7F rival
   would walk onto the player); the port picks walks and facings by geometry.
   M4r event texts (generated): NPCs whose Yellow text_asm prints one text before
   an event and another after (`import_text.event_text`, both of Yellow's code
   shapes) become
   checkevent/iftrue_jumptextfaceplayer scripts.
   M4s Silph Co 7F (hand-edited): the rival stops you at (3,2)/(3,3), battles
   (`load_rival`: Yellow's wRivalStarter party, from the lab result and Route 22's
   first battle), then leaves for the 3F warp; the Lapras worker gives LAPRAS 15
   once (EVENT_GOT_LAPRAS for Yellow's BIT_GOT_LAPRAS).
   M4t S.S. Anne (hand-edited): the Vermilion sailor checks the S.S. Ticket at the
   dock gate (18,30) and turns you back once the ship has sailed; the seasick
   captain gives HM01 after the back rub (PC's heal jingle); walking off the
   gangway with HM01 makes the ship leave (M7h: Kanto surf music until you
   leave, as in Yellow; horn; the ship's blocks step right off screen via
   `ship_at`, stern first (Yellow's sails left, out of the visible columns
   here); Pikachu just vanishes till the next map; no smoke, and block steps
   in place of Yellow's smooth raster scroll).
   M4u Bill (hand-edited BillsHouse, Route25): Bill the Pokémon asks for help and
   walks into the Teleporter; his PC runs the Cell Separator (PC sound effects
   standing in for Yellow's), Bill steps out and gives the S.S. Ticket, which
   swaps the Cerulean guards. Route 25's NEWMAP callback does Yellow's reset on
   leaving (Pokémon again if left mid-way; Bill 2 and no Nugget Bridge guy once
   helped). Not ported: Pikachu's reactions (M5). M7g: his PC's Eevee family
   menu shows each one's Pokédex entry and marks it seen, as in Yellow.
   M4v importer: Pokémon Center Chanseys (Yellow's shared PokecenterChanseyText,
   as a pokemon_event with its cry), Viridian Forest's signs (their bankswitch
   stub), and data/text/ far texts. Pets that cry after a local .Text or via a
   sound_cry_* macro (Fearow, Speary, Pidgeot) match too.
   M4w: the Safari Zone warden trades the Gold Teeth for HM04.
   M4x: Lt. Surge's trash cans revive PC's sampler (engine/events/
   vermilion_gym_trash.asm): any of the 15 cans is 1st and one neighbor is 2nd
   (Yellow: an even can, then either of a neighbor pair); a wrong can after the
   1st lock resets both. The (6,1) can is unreadable, as in Yellow. The 2nd
   lock opens the door at (4,4).
   M4y: Blaine's quiz (macros cinnabar_gate/quiz/nerd/nerd_battle). Quiz g
   opens gate g; a wrong answer walks trainer g+1 over to battle, and beating
   him opens it too. As in Yellow, the trainers have no sight and only chat
   until their gate is open. The macros use CinnabarGym's own labels (.Gates,
   .Quiz*Text). Pikachu stepping aside for the walking trainer: M5.
   M4aa: Pokémon Mansion switches (tools/yellow/import_switches.py): Yellow's
   switch door blocks become a TILES callback; macro mansion_switch toggles
   EVENT_MANSION_SWITCH_ON and redraws.
   M4ab Cerulean City (hand-edited): the rival comes down the bridge above
   the player (RIVAL0 3, a loss blacks out); the Rocket thief stops the player
   beside him, then returns TM28 (Dig), leaves and swaps the guards. The
   Electrode trainer's random texts keep Yellow's odds in 64ths.
   M4ac S.S. Anne 2F: the rival leaves the captain's room for the player at
   (36,8) or (37,8) (RIVAL1 1, Yellow's OPP_RIVAL2), then walks off.
   M4ad Pokémon Tower 2F: the rival stops the player at (15,5) or (14,6), or
   battles when talked to (load_rival RIVAL1, 2), then walks off. Yellow's
   coord list lacks its $ff terminator; the port takes just its two tiles.
   M4ae Route 22's second rival battle, set up by Giovanni's win: the same
   approach as the first, load_rival RIVAL1, 8, then he walks back left.
   Spinner tiles stay M2's native COLL_SPIN_*/STOP_SPIN collision.
   M4af Elite Four (macros elite4_battle, elite4_walk_in): each room walks the
   player in on entry (a scene, not Yellow's AUTOWALKED events), says "Don't
   run away!" at its entrance, and opens the exit after the win. Lance's stairs
   walk the player down the hallway; the entrance locks at (5/6,11). The lobby
   resets all of it (and Victory Road's boulder switch) on entry, as in Yellow.
   The exits' open blocks come from import_maps.py ALT_BLOCKS, which gives a
   script-swapped block its map-context collision (here the warp carpet) as
   DEF <MAP>_<NAME>. Rival battles keep Yellow's victory (loss) texts.
   M4ag Champion: the player walks up to the rival (load_rival RIVAL2, 1);
   Oak then arrives, congratulates, and leads to the Hall of Fame, where he
   greets the player before PC's halloffame sequence. Oak's "your PIKACHU"
   is fixed text (Yellow's starter is always Pikachu). Both rooms reset with
   the rest of the League in the lobby.
   M4ah Elevators (tools/yellow/import_elevators.py, macro yellow_elevator):
   Yellow's floor lists and warp maps become PC's elevator menu; the elevator
   exits are -1 warps, so they lead where the menu set. The Rocket Hideout
   elevator needs the Lift Key, as in Yellow.
   M4ai Cable club receptionists (cable_club_event, std cableclubreceptionist)
   say only Yellow's last no-cable line; link trades and battles are not ported.
   M4aj Prize vendors (engine/events/yellow_prizes.asm, prize_* macros):
   Yellow's prizes, levels and texts in PC's prize-room flow (coins checked
   first, menu loops); PC's TMs are reusable, so each TM prize is sold once.
   Dragon Rage's TM is Dragon Pulse (import_items' table).
   M4ak Game Corner: the clerk (50 coins for ¥1000), the coin-gift NPCs
   (coin_gift), the Rocket guarding the poster, and the poster switch opening
   the hideout stairs (ALT_BLOCKS). Hidden coins (hidden_coins, generated flags;
   Yellow's 40-coin spot gives 20) and slot machines come from import_hidden.
   No lucky machine: every slot plays PC's normal odds.
   M4al Saffron gate guards (saffron_guard): each gate takes Yellow's first
   drink (Fresh Water, Soda Pop, Lemonade) once for all four, else turns the
   player back. New flag EVENT_GAVE_SAFFRON_GUARDS_DRINK (save version bumped).
   M4am Celadon roof: the vending machines are PC's (Yellow's drinks and
   prices, plus PC's bonus drink); the girl trades each drink for its TM once
   (roof_drink). Tri Attack's TM is Volt Switch; no gym gives Rock Slide.
   M4an Route 23 badge guards (badge_guard): Yellow checks the guard's whole
   row; the port puts coord events on that row's passable cells.
   M4ao Victory Road boulder switches and holes: import_boulders reads Yellow's
   switch coords and dungeon holes; switches become inert stone-warp cells, and
   each gets a `<MAP>_SWITCHn_PRESSED` block without the stone warp. The maps
   use switch_tiles/switch_pressed, and RefreshBoulderCollision stops a boulder
   resting on a pressed switch from re-triggering. Route 23 resets the floors.
   M4ap Seafoam boulder holes (boulder_hole): any boulder in either
   hole hides itself and shows the floor below's matching boulder, as Yellow's
   toggles do.
   M4aq Oak's aides (oaks_aide, shared texts in common.asm): Route 2 gives
   TM70 Flash (PC's Flash is a TM), Route 11 the Itemfinder, Route 15 PC's
   Exp.Share in place of Exp.All, with its description rewritten to match.
   M4ar In-game trades: PC's NPCTrades table and dialog sets become Yellow's 7
   trades and 3 dialog sets (casual, evolution, happy), with Yellow's texts.
   import_text finds `ld a, TRADE_FOR_X` texts; objects use `trade NPC_TRADE_X`.
   Traded mons are OT "Trainer", Poké Ball, no item; levels follow the given mon.
   M4as Gate binoculars: import_text's 'up' kind (GateUpstairsScript_
   PrintIfFacingUp) becomes a BGEVENT_UP sign; Route 11's Snorlax view by hand.
   M4at Fuchsia dex signs (dex_sign): mark the species seen and show its entry
   (SpecialShowDexEntry, split from the Game Corner prize special). PC's entry
   view shows full data even for unowned species, unlike Yellow's.
   M4au Magikarp salesman (¥500, once) and the Name Rater, which uses PC's
   SpecialNameRater and its texts.
   M4av Museum 1F: the ¥50 ticket (coord stop and the scientist, who tells the
   back-way sneak about amber) and the Old Amber gift. Entering Pewter resets
   the ticket, as Yellow charges every visit.
   M4aw Cinnabar Lab fossils: PC's AskResurrectFossilScript (instant, no
   "go for a walk") at Yellow's level 30, with Yellow's intro and no-fossil
   lines; its other prompts keep PC's wording. The fossil is taken only once
   the Pokémon fits (PC took it first, losing it to full storage).
   M4ax Route 24: the Nugget Bridge Rocket (coord stop at the bridge's end,
   Nugget, then GRUNTM 6; a full bag walks the player back) and Damian's
   Charmander (offer_mon: an unconditional yes/no gift Pokémon).
   M4ay Vermilion: Officer Jenny's Squirtle after the Thunder Badge (offer_mon)
   and the stomping Machop.
   M4az Gates and Pewter: the Cycling Road guards (bike_guard: no Bicycle walks
   the player back), the Route 22 gate's Boulder Badge check (a badge holder
   passes silently; Yellow greets once), Lavender's ghost girl, Pewter's repel
   gardener and its two guides. The guides lead with `follow` after the player
   steps to a side their first move doesn't cross (else the two swap tiles).
   They play PC's MUSIC_SHOW_ME_AROUND for Yellow's museum guy tune.
   Importer: texts that print their own local .Text (Route 16 gate kids, Bike
   Shop, Pewter Mart, S.S. Anne). Silph Co 9F nurse heals until Giovanni falls;
   the Cerulean burglary victim checks for the Dig TM.
   Importer: Silph Co workers' SilphCo6FBeatGiovanniPrintDEOrPrintHLScript texts
   become event texts. Hideout B1F: the last grunt's win opens the door (his
   after-script, as the beaten flag is set only after the map reloads).
   S.S. Anne: the chef's random dish (Yellow's odds) and the Snorlax gentleman
   (dex_sign).
   Cerulean badge house: Yellow's eight explanations, as two 5-item menu pages
   (PC's menus space items two rows apart, so nine don't fit). Its stat-boost
   lines are Yellow's; PC has no badge boosts (M6 decides).
   Bike Voucher (PC's unused OrangeTicket key item, renamed): the Fan Club
   chairman gives it after his story; the Bike Shop trades it for the Bicycle.
   The fans' rival boasts alternate as in Yellow; once the player leaves with
   the voucher (Vermilion's NEWMAP) they switch to Yellow's photo lines. Not
   ported: the chairman's Game Boy Printer photos.
   Celadon Mansion 3F: the staff react to a complete dex (checkdexdone: 150
   owned, counted over PC's whole dex until M6); the designer shows PC's
   Diploma and the artist offers PC's diploma printing.
   ask: yes/no NPCs (Lavender ghost girl, Pewter gardener, Safari gate worker).
   Copycat: a Poké Doll for TM31 (PC's Attract); her diary PC reads facing up.
   Day Care: PC's day-care man (its wording and prices; one Pokémon, no eggs).
   Pewter's Jigglypuff sings PC's lullaby for 3 seconds (M7: Yellow's song);
   Indigo Plateau's link receptionist.
   Viridian school: the notebook's pages (yes/no per page) and the status
   blackboard (one 5-item list; B quits; the burn line names PC's ATTACK drop,
   not Gen 1's speed). Vermilion Gym's can behind Surge (any facing).
   Celadon Mansion roof house: Yellow's link-cable tips menu.
   Seafoam currents (arrive_scenes, checkdammed, seafoam_exit; one
   wSeafoamSceneID for B3F/B4F): a NEWMAP-armed deferred arrival script plus
   coord events. Until B2F's boulders dam it, B3F's current sweeps the player
   from the steps (15,8) or B2F's hole landings down to B4F (an explicit warp:
   the exit sits on water), and B4F pushes them up off its exit (Yellow's
   (20|21,16|17) tiles). Dammed, the (20|21,17) exits link B3F and B4F both
   ways. Until B3F's boulders dam B4F's current, its hole landings carry the
   player ashore at (7,10), walking the last step. Currents move at surf
   speed (fast steps); paths are Yellow's joypad lists played last-first (the
   left B4F hole steps right first to share the right path). Surf's first step
   now runs a coord event on the tile it enters (Yellow checks tiles every
   frame), so surfing onto (15,8) is swept too. Unlike Yellow's edge warps,
   the exits fire on stepping onto (20|21,17), not on pressing down there.
5. **Pikachu follower** and Yellow-specific features (happiness, beach).
   M5a follower core (`engine/pikachu/follower.asm`): the player's own starter
   Pikachu (species, OT ID and name; not an egg, not fainted) follows while
   walking, as map object `FOLLOWER_PIKACHU` (the last slot; maps use at most
   14) led through PC's `follow` queue. Map setup spawns it on the player's
   tile after warps (Yellow's), a step behind after connections, and refreshes
   it after battles, link returns and Continue (fainted: gone). Bike and Surf
   put it away, leaving the water or the bike brings it back. The player walks
   through it (they swap places, as in Yellow); NPCs don't. Talking runs its
   script from its own bank. It walks as Yellow's Pikachu sprite (M7a:
   `SPRITE_PIKACHU` reuses PC's unused Walker slot, with shades 1 and 2
   swapped so PAL_NPC_YELLOW makes the body yellow and the stripes tan; the
   Summer Beach House Pikachu stays a menu icon for its cry). Scripted
   `follow` (escorts) puts it away; `stopfollow` brings it back on the
   player's tile. Healing (nurse, Mom, Silph's nurse),
   the PC and the Day Care refresh it; other party changes (items, trades,
   evolution, Oak's lab heal) take effect on the next map. Followers copy
   only moves (steps, slides, spins, jumps; no turns, sleeps, emotes or
   effects such as Dig's return), and the 5-byte follow queue drops steps
   rather than spill into wPlayerStruct. Leaving the water, it waits a step
   on the water tile. A map it isn't out on clears its slot.
   M5b: talking to Pikachu shows Yellow's reaction by the starter's PC
   happiness (Yellow's neutral-mood column: looks away / down / blinks /
   happy / jumps / fond / loves), or asleep, unwell, or trembling in Pokémon
   Tower, with its cry (none asleep); text stands in for Yellow's animated
   pics (M7). Yellow's mood and its event modifiers aren't ported.
   getpikahappy (0 without the starter): Melanie gives Bulbasaur at 147+, the
   Museum 2F hiker and the Celadon Mansion granny (cry at 251+) react by
   happiness. Unlike Yellow's global happiness, the starter must be in the
   party and alive (Melanie waits; the granny skips the cry). Summer Beach
   House shows Yellow's no-surfing-Pikachu texts (the surfing minigame isn't
   ported).
   M5c cutscenes (macros/scripts/yellow.asm; no-ops without Pikachu out):
   `pikamove` (scripted moves), `getpikaside` (a following Pikachu's side of
   the player), `pikadodge SIDE[, MOVES]` (out of the way, then
   `pikarefollow`: PC's follow restarts from any tile next to the player),
   `pikastay` (stands until the next map), `checkpikawell`,
   `checkpikastaying`. Dodges, by Yellow's sides and moves: Oak's lab (the
   rival with the Pokédex), the Viridian old man, the Pokémon Tower 2F rival,
   the Game Corner Rocket, Cinnabar's quiz trainers, Bill walking around the
   player; at Mt. Moon it slips under the player into the taken fossil's
   place. Bill's house (until Bill is himself) and the Fan Club (first visit,
   then 1 in 10) use `arrive_scenes`: Pikachu wanders off puzzled, or runs to
   CLEFAIRY, and stays; the puzzled one turns with a "!" when Bill leaves the
   Cell Separator. The Pewter Gym guide (generated) warns a player with the
   starter. Differences: a diagonal Pikachu never dodges (Yellow sorts it by
   row); moves are steps, not Yellow's delays and diagonal hops; the puzzled
   Pikachu doesn't follow Bill into the Cell Separator; talking to a staying
   Pikachu gives its usual reaction, not Yellow's place-specific one, and it
   doesn't rejoin; Day Care cries aren't played, and a withdrawn Pikachu
   appears on the player's tile.
6. **Wild data, trainers, items, marts** from Yellow.
   M6a (`tools/yellow/import_wild.py`): Yellow's grass/water tables (55/8
   maps) with its odds out of 256 (51,51,39,25,25,25,13,13,11,3); PC's
   time-of-day slots, long-grass bias and Surf level boost are gone, and grass
   and water share one 10-slot layout. Fishing: the Old Rod always hooks a
   Lv5 Magikarp; the Good Rod (half the time) Goldeen/Poliwag Lv10 anywhere;
   the Super Rod bites half the time on Yellow's 31 maps (40/30/20/10% slots)
   and elsewhere says "Looks like there's nothing here." PC's fished items and
   swarms are gone. Indoor maps (Pokémon Tower, Power Plant, Mansion) give
   encounters on any tile, as in Yellow, and Sweet Honey works there. Deferred:
   the Pokédex shows Old/Good Rod catches only on Super Rod maps, keeps PC's
   (now identical) morning/day/night grass pages, and fishing while surfing is
   still allowed. Rock Smash and headbutt still read PC's emptied tables.
   M6b (`tools/yellow/import_marts.py`): Yellow's 14 marts replace PC's
   (Indigo Plateau's clerk is hand-wired in its lobby). Items cost PC's prices;
   Celadon 2F's TM counter sells the substitute TMs at Yellow's prices.
   M6c (`import_trainers.balance`): Yellow's trainer classes get Gen 1 stats in
   PC's attribute and DV tables: DVs 9/8/8/8 and no EVs; prize money base =
   Yellow's / 400 rounded (PC pays 4 x base x level, so some classes pay up to
   20% more or less than Yellow); switching only for Juggler, Cooltrainer F and Agatha;
   move choices 1/2/3 become AI_BASIC/AI_SETUP/AI_TYPES (PC's richer AI off).
   Items are approximate: Yellow's AI item fills PC's two slots (both if its
   count allows two), but PC uses each slot once per battle, only on its
   highest-level Pokémon, and by PC's context rules (e.g. Brock's Full Heal cures
   only sleep, freeze or bad poison); Yellow allows its count per Pokémon.
7. **Polish**: Yellow palettes/roofs, music, title, credits.
   M7c (`tools/yellow/import_roofs.py`): roofs follow Yellow's per-map table
   (towns and routes 1-25 take a town's roof; forest-tileset maps get
   `ROOF_FOREST`, Yellow's tree green in colours 1-2; colour 0: M7i), looked
   up via the generated `MapRoofs`
   (`ROOF_*` rows; `paletteswap` takes them in place of PC's `GROUP_*`). The
   colours are PC's for each town (Indigo: PC's Route 23), not Yellow's single
   shades, for their time-of-day variants. Not ported: Route 6's top rows in
   Saffron's roof. Kanto has no overcast: `OvercastRoofPals` = `RoofPals`.
   The Town Map (M7b) also stops on PC's 13 Kanto-only landmarks (Route 26-28,
   Dim Cave, ...), and Cinnabar Lab is outside its scroll range.
   M7j music: map music was set in M2 (`MUSIC` in import_maps.py); all maps
   are in PC's Kanto region, so bike, Surf and regional battle music are PC's
   Kanto tracks. `import_trainers.encounter_music` gives Yellow's classes
   Yellow's three sighting themes (its EvilTrainerList and FemaleTrainerList,
   else male) as PC's Rocket, Lass and Youngster encounters (the Channeler is
   male in Yellow's lists). Yellow's scripted engages (gym leaders, the
   Rockets, Giovanni, the Karate Master) start a theme the battle music cuts
   off at once, so they play none here; the Mt. Moon Super Nerd, a PC trainer
   object, plays his before his line. Not ported: Yellow's own recordings
   (PC's remixes stand in), the Jigglypuff song, Oak's and the rival's
   meeting themes where PC scripts differ, and PC's battle music beyond
   Yellow's wild, trainer, gym leader and final tracks (night wild battles,
   Safari Zone, legendaries, Rocket battles).
   M7i (`tools/yellow/import_palettes.py`): Yellow's per-tileset palette sets.
   PC's indoor set is patched to Yellow's INDOOR_* (green and brown colour 0);
   cave (PALETTE_NITE) colours already match. `special_bg_pal tileset`
   entries add `BENCH_GUY_PAL` (on screen: the Poké Ball on the Pokémon
   Center PC, as in Yellow) and the forest's rocks and tree colour 0, the
   latter per time of day from PC's colours (Yellow's at day). The tool runs
   from `import_maps.py` and fails if a set's maps don't use the time of day
   its colours assume. Not ported: `PC_POKEBALL_PAL` and `ALT_TEXTBOX_PAL`
   (slot 7; no map shows the tiles that use it, and the frame only uses
   colours 0 and 3) and outdoor water colour 0 at day (PC's pale green, not
   Yellow's pale blue).
   M7k title and credits: the logo's subtitle reads POLISHED YELLOW and the
   version line credits `RANGI42+PRET` (Makefile `AUTHOR`; `&` overflows
   the faithful debug line's 20 tiles). Yellow's title
   Pikachu (its 12x9 box, tail column and eye sprites) replaces Suicune, the
   Unown and the crystal, composed by `tools/yellow/import_title.py` into
   `gfx/title/pikachu.png`, white-outlined for PC's black backdrop; the logo
   sits a row higher to make room. Not ported: Yellow's blinking eyes,
   speech bubble and Pikachu cry. The credits' staff heading says Polished
   Yellow and ends with Polished Crystal (Rangi42 & contributors) and
   Yellow's disassembly (pret).
