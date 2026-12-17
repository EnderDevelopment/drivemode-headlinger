# Drivemode Headlinger – FiveM Vehicle Tuning Panel (GTA V Mod)

Drivemode Headlinger is a FiveM resource (Lua + NUI) for GTA V multiplayer servers that gives whitelisted staff — owners and developers only — an exclusive in-game vehicle tuning panel. Sitting in any car and typing the `headlinger` command (or pressing the F7 key) slides a panel in on the right side of the screen, where you can change tire/wheel type, wheel size and width, engine power for acceleration, transmission, brake and suspension levels, and the primary and secondary paint colors. Every tuning request is re-checked on the server side against the identifier lists in the config, so only the whitelisted owner and developer accounts can actually apply changes.

## Install
1. Copy the `headlinger_panel` folder into your server's `resources` folder.
2. Add the following line to your `server.cfg`:

   ensure headlinger_panel

3. Open `config.lua` and add your identifiers to the `Config.Authorized.owners` and `Config.Authorized.developers` lists (license, steam, discord, etc.). You can find identifiers with the `status` command in the server console or from your players database. Only players on these lists can use the panel.
4. Restart the server, or run `refresh` and then `ensure headlinger_panel` in the server console.

## Use
1. Sit in any vehicle as the driver (passengers are blocked by default; set `Config.AllowPassengers = true` in `config.lua` to allow them).
2. Type `headlinger` in chat or the console, or press F7 (default key binding, changeable in the GTA V key settings).
3. The panel opens on the right side of the screen and shows the current vehicle model and license plate.
4. Adjust what you need:
   - Tire type: Sport, Muscle, Lowrider, SUV, Offroad, Tuning, High End, Benny's.
   - Wheel size and wheel width sliders (0.5–2.0) with live value display.
   - Engine power / acceleration multiplier slider (0.5x–5.0x).
   - Transmission level (stock to race), brake level (stock to race), suspension level (stock to race).
   - Primary and secondary paint colors via a color picker.
5. Click the Apply button (Alkalmazás). The server verifies your authorization again and applies the tuning to the vehicle you are sitting in.
6. Close the panel with ESC or the close button (Bezárás).

Notes:
- The panel interface text is Hungarian.
- Tuning is applied live to the current vehicle and is not saved to a database.

---

More Minecraft mod projects by EnderDevelopment: https://github.com/EnderDevelopment

Project page: https://dash.enderdevelopment.com/community/f4b7c1c2-2420-44c5-a843-d5f1167678fe?utm_source=github&utm_medium=readme&utm_campaign=auto_publish&utm_content=f4b7c1c2-2420-44c5-a843-d5f1167678fe
