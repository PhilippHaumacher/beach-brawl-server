# Beach Brawl Server

Fester Spielserver für **Beach Brawl** auf dem Raspberry Pi (Pi 4 oder 5, **Raspberry Pi OS 64-bit**).
Der Server hat keinen eigenen Spieler, läuft im Hintergrund als Dienst, startet mit dem Pi
und holt sich neue Versionen selbst (nur wenn gerade niemand spielt).

## Installieren

Auf dem Pi im Terminal:

```sh
curl -fsSL https://raw.githubusercontent.com/PhilippHaumacher/beach-brawl-server/main/install.sh | sh
```

Das macht dasselbe wie:

```sh
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://raw.githubusercontent.com/PhilippHaumacher/beach-brawl-server/main/beach-brawl.gpg | sudo tee /etc/apt/keyrings/beach-brawl.gpg >/dev/null
echo "deb [arch=arm64 signed-by=/etc/apt/keyrings/beach-brawl.gpg] https://raw.githubusercontent.com/PhilippHaumacher/beach-brawl-server/main stable main" | sudo tee /etc/apt/sources.list.d/beach-brawl.list
sudo apt-get update
sudo apt-get install beach-brawl-server
```

## Router

Im Router den **UDP-Port 7777** an den Pi weiterleiten (Fritzbox: Internet → Freigaben →
Portfreigaben → Gerät für Freigaben hinzufügen → Pi auswählen → Neue Freigabe → Portfreigabe,
Protokoll **UDP**, Port **7777**, IPv4 und IPv6 anhaken).

Der Server meldet seine aktuelle Adresse selbst. Im Spiel steht in der Lobby dann
**„Server beitreten“**.

## Nützliche Befehle

| Was | Befehl |
|---|---|
| Stand und letzte Meldungen | `beach-brawl-status` |
| Laufend mitlesen | `journalctl -u beach-brawl-server -f` |
| Neu starten | `sudo systemctl restart beach-brawl-server` |
| Sofort aktualisieren | `sudo apt-get update && sudo apt-get install beach-brawl-server` |
| Einstellungen | `sudo nano /etc/beach-brawl/server.cfg` |
| Konten der Spieler anzeigen | `sudo beach-brawl-konto` |
| Spieler hat sein Passwort vergessen | `sudo beach-brawl-konto passwort NAME`, dann im Spiel „Neues Konto“ mit demselben Namen |
| Entfernen (löscht auch die Konten) | `sudo apt-get purge beach-brawl-server beach-brawl-engine` |

Die Konten (Name, Prüfwert des Passworts, Fortschritt) liegen in `/var/lib/beach-brawl-server`.
Bei einer neuen Version bleiben sie erhalten.

## Inhalt

- `beach-brawl-engine`: Godot-Laufzeit (offizielle Exportvorlage für Linux arm64)
- `beach-brawl-server`: das Spiel ohne Töne und Bilder, Dienst `beach-brawl-server`,
  Aktualisierung über `beach-brawl-server-update.timer` (alle 20 Minuten, nur ohne Spieler)
