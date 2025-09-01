import Foundation

/*
 Pseudocode
 - Begrüßung
 * Menü()
  - neues Spiel mit neuem Spieler
  - neues Spiel gleicher Spieler Level + 1
  - Rangliste anschauen
  - Spiel beenden
 
 * Spielername abfragen
 
 * Spielstart()
 * Spielrunden
  - Heldenaktion
    - Auswahl Angriff() oder Item()
    * Angriff:
        - Zahl abfragen und mit Zufallszahl einen Angriffsfaktor berechnen
        - Angriff berechnen
        - prüfen ob gestorben und gegebenenfalls entfernen
    * Item:
        - Itemauswahlliste
        - Item anwenden und Werte berechnen
        - weiter zu * Angriff
        - prüfen ob gestorben und gegebenenfalls entfernen
  - Gegnerrunde
    - Angriff berechnen
 
 * nach jeder Runde Ausgabe Statusbalken (grafisch und in %)
 * wenn alle Character einer Fraktion tot dann Ausgabe Sieg/Niederlage und wieder zum Menü()
 */
let red = "\u{001B}[31m"
let green = "\u{001B}[32m"
let pink = "\u{001B}[38;5;200m"
let orange = "\u{001B}[38;5;1m"
let weißback = "\u{001B}[48;5;255m"
let grauback = "\u{001B}[48;5;252m"
let gelb = "\u{001B}[38;5;226m"
let lightred = "\u{001B}[38;5;198m"
let blue = "\u{001B}[38;5;4m"
let lightgrey = "\u{001B}[38;5;103m"
let schaden = "\u{001B}[38;5;198m"
let heilen = "\u{001B}[38;5;155m"
let magenta = "\u{001B}[35m"
let status = "\u{001B}[38;5;255m"
let bold = "\u{001B}[1m"
let blinken = "\u{001B}[5m"
// alle zuvor verwendeten Formatierungen zurücksetzen, ohne bleiben sie auch in den nächsten prints bestehen
let reset = "\u{001B}[0m"

print("\n🧙🏽‍♂️ 🧌 Willkommen zu Dragonquest! 🐲 🐉".colorChange("Überschrift"))
print("""
Im Auenland drohte ein gefräßiger Drache und seine zwei Jungdrachen den gesamten Viehbestand zu verschlingen.
Die 3 besten Kämpfer des Landes - ein Ritter, ein Elf und ein Magier - zogen aus um die Drachen zu bezwingen und ihr Land vor dem Hungertot zu bewahren.

Gameplay: Du schlüpst in die Rolle des Kriegers und gibst in jeder Runde eine Zahl von 1 bis 10 in die Konsole ein. Je näher deine Zahl an der Zufallszahl der jeweiligen Runde liegt umso stärker wird dein Angriff ausfallen.
""".colorChange("Textfeld"))

var game: Game = Game()
game.menue()


