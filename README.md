# System bar per herdr

CPU e RAM sempre visibili nella riga in basso di herdr. Solo Linux: legge `/proc` con `sh` e `awk`.

```sh
git clone https://github.com/itacsqv2/herdr-system-bar
herdr plugin link "$PWD/herdr-system-bar"
```

In `~/.config/herdr/config.toml`, sezione `[ui]`, poi `herdr server reload-config`:

```toml
tab_bar_position = "bottom"
tab_bar_right = [
  { type = "command", command = "sh /percorso/herdr-system-bar/bar.sh", interval_seconds = 3, timeout_seconds = 2 },
]
```

- La CPU è la media di tutti i core su mezzo secondo.
- La RAM usata è totale meno `MemAvailable`, quindi la cache del disco non conta.
- 🟢 sotto il 70%, 🟡 dal 70%, 🔴 dal 90%.

Test: `sh test.sh`

Accanto ci sta bene [herdr-claude-usage](https://github.com/itacsqv2/herdr-claude-usage), con i limiti di Claude e lo stato degli agenti.

Licenza: [MIT](LICENSE)
