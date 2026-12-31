# Lzy Hub — Loader

Loader dengan tampilan dark + accent ungu: Home, pilih game (list pakai icon
game), halaman VIP, slide transition antar halaman, toast, window bisa digeser,
auto scale, dan `RightShift` buat sembunyiin / tampilin lagi.

**Tanpa key system dan tanpa link Discord.** Semua script langsung bisa
dijalanin, gak ada halaman key / getkey.

Fitur:

- Deteksi game yang lagi dimainin (baris game aktif naik ke atas + tanda GAME INI).
- Search script di halaman pilih game.
- Tombol `RUN` di tiap baris buat jalanin script (download → loadstring → execute).
- Tombol `AUTO 24J` di tiap baris: Auto Execute 24 jam lewat autoexec +
  queue_on_teleport, plus banner countdown / `STOP` di Home.
- Script yang butuh `SCRIPT_KEY` di-set `KEYLESS` lewat `getgenv()` sebelum dijalanin.
- Halaman VIP tetap ada dan kebuka (gak dikunci key lagi).

Isi daftar script: Chop Tree and Grow an Egg, Lzy Hub Script (dari repo
`Lzu-hub`), Eleons, Anime Pixel Legend, Steal with Spider Arms, Throw Food For
Animals, Violent District, Break and Steal, Anime Dice, Capybara VS Plant,
Steal an Egg, Grow a Chicken Fighter, Anime Expedition, Iron Souls,
Anime Card Farm, Roblox Anti AFK, Tap Heroes: PS99, Haze Seas,
Build a Ring Farm, Evomon, dan Evomon Gold V4 (VIP).

## How to run

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/main.lua"))()
```

Kalau raw GitHub lemot, ganti `raw.githubusercontent.com/...` jadi
`cdn.jsdelivr.net/gh/muhawalrajab-glitch/loader.@main/main.lua` (bentuk URL
jsDelivr-nya: `https://cdn.jsdelivr.net/gh/muhawalrajab-glitch/loader.@main/main.lua`).
