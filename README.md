# felker.org

Quellcode der persönlichen Website von Rolf Felker: <https://www.felker.org>

Die Seite ist ein einseitiger Online-Lebenslauf. Sie wird mit [Hugo](https://gohugo.io) gebaut und über GitHub Pages veröffentlicht. Das Design kommt ohne externes Theme aus und passt sich an Smartphone, Tablet und Desktop an. Für den Druck gibt es eine eigene A4-Fassung.

## Zwei Repositories

| Repository | Lokaler Ordner | Inhalt |
|---|---|---|
| [rfelker.github.io.hugo](https://github.com/rfelker/rfelker.github.io.hugo) (dieses) | `site/` | Quellcode: Texte, Vorlagen, Gestaltung |
| [rfelker.github.io](https://github.com/rfelker/rfelker.github.io) | `rfelker.github.io/` | Fertig gebaute Seite, die GitHub Pages ausliefert |

Beide Ordner müssen nebeneinander liegen, weil `deploy.sh` die gebaute Seite nach `../rfelker.github.io` kopiert. In `rfelker.github.io/` nichts von Hand ändern: Der Inhalt wird bei jedem Deploy ersetzt.

## Einrichten

Benötigt wird nur Hugo, ab Version 0.158:

```bash
brew install hugo
```

Beide Repositories nebeneinander klonen:

```bash
mkdir homepage && cd homepage
git clone https://github.com/rfelker/rfelker.github.io.hugo.git site
git clone https://github.com/rfelker/rfelker.github.io.git
```

## Etwas ändern und veröffentlichen

Alle Befehle werden im gemeinsamen Ordner `homepage` ausgeführt, also eine Ebene über `site/`.

1. Texte in `site/homepage/data/content.yaml` anpassen.

2. Das Ergebnis lokal ansehen, unter <http://localhost:1313>:

   ```bash
   hugo server --source site/homepage
   ```

3. Die Seite bauen und nach `rfelker.github.io/` kopieren:

   ```bash
   ./site/deploy.sh
   ```

   Schlägt der Build fehl, bricht das Skript ab und die bisherige Fassung bleibt erhalten.

4. Den Quellcode sichern:

   ```bash
   git -C site add -A
   git -C site commit -m "Beschreibung der Änderung"
   git -C site push
   ```

5. Die Änderungen an der fertigen Seite prüfen und veröffentlichen:

   ```bash
   git -C rfelker.github.io diff
   git -C rfelker.github.io add -A
   git -C rfelker.github.io commit -m "Beschreibung der Änderung"
   git -C rfelker.github.io push
   ```

   Nach dem letzten Befehl ist die Änderung öffentlich. Bis sie auf www.felker.org erscheint, kann es ein paar Minuten dauern.

## Wo finde ich was?

Alle Pfade beziehen sich auf dieses Repository.

| Datei | Zweck |
|---|---|
| `homepage/data/content.yaml` | Alle Inhalte des Lebenslaufs |
| `homepage/layouts/index.html` | Aufbau der Seite |
| `homepage/layouts/partials/berufsweg.html` | Zeitstrahl im Profilbereich |
| `homepage/layouts/partials/head.html` | Seitentitel, Vorschau für Suchmaschinen und soziale Netzwerke |
| `homepage/layouts/404.html` | Fehlerseite |
| `homepage/assets/css/cv.css` | Gestaltung, auch für den Druck |
| `homepage/static/` | Bilder, Favicons und Schriften |
| `homepage/config.toml` | Hugo-Einstellungen |
| `config/CNAME` | Domain für GitHub Pages |
| `deploy.sh` | Baut die Seite und kopiert sie |

### Zeitstrahl

Der Zeitstrahl hat in `content.yaml` einen eigenen Abschnitt `Berufsweg` mit Kurzfassungen der Rollen. Bei einer neuen Rolle also beide Stellen anpassen: `Experience` und `Berufsweg`.

- Die Breite der Felder ergibt sich aus den Werten bei `Start`. Das letzte Feld läuft bis zum Tag des Builds.
- `­` in einem Text ist eine unsichtbare Trennstelle, `⁠` verhindert einen Zeilenumbruch.

## Schriften

Die Schrift [Barlow](https://github.com/jpt/barlow) liegt im Repository und steht unter der SIL Open Font License, siehe `homepage/static/fonts/OFL.txt`.
