# Tempest (Atari 5200) – 3-15-84 prototype: disassembly and finished build

## Files
- `tempest5200.s`: full ca65 disassembly with hardware labels and the enemy state table annotated. Every change is wrapped in `.if FIXES`.
- `tempest5200.cfg`: ld65 config. The code sees the 16K as $6000–$9FFF (chip 1 at $6000, chip 2 at $8000).
- `Tempest_5200_finished.bin`: the 16K ROM, a two-chip 5200 cart. In atari800 use cart type 6.

## Build
    ca65 -D FIXES=1 tempest5200.s -o t.o && ld65 -C tempest5200.cfg t.o -o Tempest_5200_finished.bin
    ca65 -D FIXES=0 tempest5200.s -o t.o && ld65 -C tempest5200.cfg t.o -o original.bin   # byte-identical to the prototype
    (-D DBGTYPE=1..4 forces one enemy type: flipper, tanker, fuseball, pulsar)

## What the prototype was
A build made to test the Pulsar. Much more of the game is in the ROM than you can see when playing it:
- **Present and working:** the title and level-select screen with bonuses, all the tube shapes and colours, and claw movement and shooting. The level-to-level zoom with bonus scoring also works once a level can actually be cleared.
- **Present but unreachable:** complete flipper code (climb, flip and catch the claw), tanker code (climbs, then splits into two flippers) and fuseball code. Their shot-collision and scoring code is there too. The enemy-state jump table at $74D1/$74DE still points at all of them.
- **What disabled them:** the spawn routine ($74EB) ends in `JMP $756E`, which always creates a pulsar. That jump skips the spawn code for the other three enemy types, sitting just after it at $7510, $7525 and $7560.
- **The pulsar was a stub:** its handler ($7B8D) crept up the tube with no shot or claw collision and no rim behaviour.
- **Death was a stub:** being caught only played a sound ($7359), and lives never went down.
- **Bug, slots 5–6:** the pulsar spawn wrote `$1CE2,x` for slots 5 and 6. That table only has 5 entries, so it overwrote $1CE7/$1CE8 (the tanker-partner slot and the spawn count).
- **Bug, fuseball count:** a fuseball shot on the rim was subtracted from the wrong counter. The counter wrapped and the level could never end.
- **Bug, level end:** the level-end test ignored the pulsar count.
- **Unused feature:** the menu offers 2 players, but no player alternation was written.

## What was changed (new code in the empty $9357–$9FE6)
1. **SPAWN:** picks the enemy type by level. Flippers appear from level 1, tankers from 3, fuseballs from 11 and pulsars from 17. The tanker pairing slot takes priority. Slots 5–6 have no player/missile graphics object, so only line-drawn pulsars spawn there.
2. **PULSAR:** a new state-7 handler. Pulsars climb, can be shot (+200), and sit on the rim pulsing. They step along the rim towards the claw, electrocute it if they pulse in its lane, and can be shot from just below the rim. Their timer uses $1CC3,x, which has 7 entries.
3. **DEATH:** flash and sound, lose a life, then restart the level with the live enemies returned to the pool. In 2-player games the players alternate (score and level are swapped). The game ends when a player runs out of lives.
4. **FUSEDEC:** fixes the fuseball counter.
5. **Level end:** the level-end test now waits for pulsars too.
6. **NEWGAME:** sets up the second player's save area.

## Not done
- **Spikers and spikes:** there is no spiker enemy. The routine at $7C66 is a random spike-growing demo, disabled by an `RTS` at $7C65 in the prototype, and it stays disabled.
- **Superzapper:** not implemented. There is no code for it in the ROM.
- **Rim enemies:** flippers and fuseballs on the rim don't stop a level from ending. This matches how the prototype counted them.
