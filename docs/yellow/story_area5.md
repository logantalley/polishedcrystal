# Wave 3, area 5: story status

Routes 19–21 and 23, Seafoam Islands, Cinnabar Island, the Pokémon Mansion, the Power Plant, Victory Road,
Indigo Plateau (Elite Four, Champion, Hall of Fame, credits), Cerulean Cave, Viridian Gym.
Tests: `tests/test_yellow_story_area5.py`. Set `YELLOW_SLOW=1` to also run the Lorelei win and the
Champion → Hall of Fame → credits → Continue run.

| Map | Status | Left / notes |
|---|---|---|
| Route19, Route21 | done | trainers only (no cut trees in Yellow) |
| Route20 | done | Seafoam boulder reset callback (Yellow Route20BoulderScript) |
| Route23 | done | 7 badge-check rows (coord events), guards re-check on talk; resets the Victory Road switches |
| SeafoamIslands1F–B4F | done | boulders down holes (stone tables), player holes, B3F/B4F currents until both boulders are down, current warps; Articuno static |
| CinnabarIsland | done | gym door needs the Secret Key; leaving resets the Mansion switch and the "still reviving" fossil flag |
| CinnabarPokecenter | done | shared link receptionist (`YellowLinkReceptionistScript`) |
| CinnabarMart | done | imported mart and NPCs |
| CinnabarGym | done | 6 quiz machines (correct → gate opens; wrong → the trainer behind it walks over and battles), gates in a TILES callback, Blaine, Volcano Badge, TM38 → TM_FIRE_BLAST, gym guide, statue |
| CinnabarLab, CinnabarLabTradeRoom | done | Buffy (Golduck ↔ Rhydon) and Cezanne (Growlithe ↔ Dewgong) trades |
| CinnabarLabMetronomeRoom | done | TM35 Metronome → TM_SAFEGUARD (per item_map) |
| CinnabarLabFossilRoom | done | Yellow flow: hand over a fossil, leave, come back for a Lv30 Omanyte/Kabuto/Aerodactyl; Sticky trade (Kangaskhan ↔ Muk) |
| PokemonMansion1F–3F, B1F | done | secret switches toggle EVENT_MANSION_SWITCH_ON and swap the gate blocks on every floor; 3F holes to 1F/2F; Secret Key ball on B1F; journals |
| PowerPlant | done | Zapdos, Voltorb/Electrode statics |
| VictoryRoad1F–3F | done | boulder switches (polling scene + TILES callback), 3F hole to 2F; Moltres static |
| IndigoPlateau, IndigoPlateauLobby | done | lobby resets the League (E4 flags, room scenes); shared link receptionist |
| LoreleisRoom, BrunosRoom, AgathasRoom | done | walk-in, "Don't run away!", exit opens after the win |
| LancesRoom | done | walk-in, door locks behind, Lance battle |
| ChampionsRoom | done | rival team from `special YellowGetRivalStarter`; Oak walks in, the player follows him to the Hall of Fame |
| HallOfFame | done | Oak's speech, `halloffame` (save, credits with MUSIC_CREDITS_RBY), Continue returns to Pallet Town; hides the Cerulean Cave guy |
| CeruleanCave1F, 2F, B1F | done | Mewtwo static (Lv70); entry depends on Cerulean City hiding the guard (EVENT_TOGGLE_CERULEAN_CAVE_GUY, set at the Hall of Fame) |
| ViridianGym | done | area 3's `YellowSpinnerArrow` for the arrows; Giovanni, Earth Badge, TM27 → TM_BULLDOZE; starts the Route 22 rival battle |

Pikachu: the only follower branch is the Cinnabar Gym wrong-answer step (`; TODO(pikachu)`).
