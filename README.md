# Lzy Hub — Chop Tree and Grow an Egg

Versi ini cuma pakai satu sumber script:

https://pastefy.app/i75PqdR9/raw

Tidak ada loader daftar-game dan tidak ada script game lain. `main.lua`
langsung download lalu menjalankan script Chop Tree and Grow an Egg dari
Pastefy tersebut, dengan retry download sampai 3 kali dan notifikasi kalau
download / load / runtime-nya error.

Fitur script-nya mengikuti script sumber, termasuk Auto Chop, ESP, dan
travel antar-area.

## How to run

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/main.lua"))()
```

Kalau raw GitHub lemot, pakai jsDelivr:

```lua
loadstring(game:HttpGet("https://cdn.jsdelivr.net/gh/muhawalrajab-glitch/loader.@main/main.lua"))()
```

`games/chop-tree.lua` isinya sama dengan `main.lua`.
