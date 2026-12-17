# headlinger_panel

FiveM resource - Headlinger jármű tuning panel.

## Beszerelés
1. Masold a `headlinger_panel` mappat a szerver `resources` mappajaba.
2. Add hozza a `server.cfg`-hez: `ensure headlinger_panel`
3. Nyisd meg a `config.lua`-t es tedd be az `owners` es `developers` listaba az identifier-eket (license, steam, discord stb.). Csak ezek a jatekosok tudjak hasznalni a panelt.

## Hasznalat
- Ulj be egy kocsiba, majd ird be a chatre / konzolra: `headlinger` (vagy nyomd meg az F7-et).
- A kepernyo jobb oldalan feljon a panel: kerlek/gumi (tipus, meret, szelesseg), gyorsitas/motor erosseg, valto, fek, futomu, es a kocsi szinek.
- ESC vagy a Bezaras gomb zari.

## Funkciok
- Gumi tipus (Sport, Muscle, Lowrider, SUV, Offroad, Tuning, High End, Benny's)
- Kerek meret es szelesseg csuszka
- Motor erosseg (gyorsitas) 0.5x - 5.0x
- Sebessegvalto, fek, futomu szintek
- Elso es masodlagos kocsi szin
- Jozmansag-ellenorzes szerver oldalon (owner + developer csak)

## Megjegyzes
Ez egy FiveM resource (Lua + NUI), nem Minecraft mod, ezert jar-ba nem buildelheto ezen a platformon. A fent leirtak szerint kell telepiteni.
