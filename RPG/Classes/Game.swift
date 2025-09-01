//
//  Game.swift
//  RPG
//
//  Created by Heiko Köhler on 21.01.25.
//

import Foundation

class Game {
    var spielerName: String = "noName"
    var level: Int = 1
    var helden: [Charakter] = []
    var gegner: [Charakter] = []
    var runden: Int = 1
    var itemBeutel: ItemBeutel = ItemBeutel()
    var rangListe = Rangliste()
    var winLastGame: Bool = false
    

    
    func menue() {
        print()
        print("Dragonquest Menü".colorChange("Überschrift1"))
        print("1. Neues Spiel mit neuem Spieler starten".colorChange("Menü1"))
        if winLastGame {
            print("2. Neues Spiel mit gleichem Spieler starten (Level: \(level + 1))".colorChange("Menü1"))
        } else {
            if spielerName == "noName" {
                print("2. Option erst verfügbar wenn Spieler angelegt ist!".colorChange("Fehler1"))
            } else {
                print("2. Level wiederholen mit gleichem Spieler (Level: \(level))".colorChange("Menü1"))
            }
        }
     
        print("3. Rangliste anzeigen".colorChange("Menü1"))
    print("4. Spiel beenden".colorChange("Menü1"))
    print("Ihre Auswahl (mit Zahl 1-4 auswählen): ", terminator: "")
        
        if let input = readLine() {
            switch input {
            case "1":
           //neues Spiel starten mit Spielername Abfrage
                mainCharacterName()
            case "2":
           //neues Spiel mit gleichem Spieler (Level + 1)starten, falls noch kein Spiel gespielt wurde dann doch erst Name eingeben
                    if spielerName == "noName" {
                        print("Sie haben noch nicht gespielt und müssen mit Level 1 beginnen!\n Bitte erst Spielername anlegen!".colorChange("Fehler"))
                        mainCharacterName()
                    } else {
                        //Spiel wird mit nächstem Level erstellt wenn vorheriges Level gewonnen wurde
                        if winLastGame {
                            loadGame(spieler: spielerName, levelNeu: level + 1)
                        } else {
                            loadGame(spieler: spielerName, levelNeu: level)
                        }
                    }
            case "3":
            //Rangliste anzeigen
                    rangListe.rangListeSortiert()
                menue()
            case "4":
           //Spiel beenden
                    print("Vielen Dank das sie DragonQuest gespielt haben!\nAlle Spielstände werden zurück gesetzt.".colorChange("Ende"))
                //return
                exit(0)
            default:
                    print("Falsche Eingabe. Bitte wählen Sie eine Zahl zwischen 1 und 4.".colorChange("Fehler"))
                menue()
            }
        }
    }
    
    func mainCharacterName() {
        //Name des Spielers erfragen
        print("\nBevor wir starten musst du mir noch deinen Namen für die Rangliste geben: ".colorChange("Ende"), terminator: "")
          while let mainChar = readLine() {
              if !mainChar.isEmpty {
                  self.spielerName = mainChar
                  print("""
  
  Hallo \(mainChar) viel Spaß bei deinem Abenteuer!
  Du kämpfst mit dem Ritter Siegfried, dem Elf Elohir und dem Magier Sariel.
  Nach einer langen beschwerlichen Reise entdeckt ihr vor einer Höhle am Fuße des Berges
  den Drachen Atrael, noch bevor er euch entdeckt beginnt ihr mit eurem Angriff.
  
  """.colorChange("Textfeld"))
                  //Spiel wird mit Level 1 erstellt
                  loadGame(spieler: mainChar, levelNeu: 1)
                  game()
                  break
              } else {
                  print("Etwas ist schief gegangen, bitte Name erneut eingeben:".colorChange("Fehler"), terminator: "")
              }
          }
      }
    
    func fightMenue() {
        
    print()
        print("Dragonquest Kampfmenü".colorChange("Überschrift2"))
       
        print("1. Drachen angreifen".colorChange("Menü2"))
        print("2. Item benutzen (\(itemBeutel.heiltraenke.count))".colorChange("Menü2"))
        print("Ihre Auswahl eingeben:", terminator: "")
        
        if let input = readLine() {
            switch input {
            case "1":
                    fight()
            case "2":
                    if itemBeutel.heiltraenke.isEmpty {
                        print("Du hast keine Tränke".colorChange("Fehler"))
                        runden -= 1
                    } else {
                        itemAuswahl()
                    }
            default:
                    print("Falsche Eingabe. Bitte wählen Sie eine Zahl zwischen 1 und 2.".colorChange("Fehler"))
                    runden -= 1
            }
        }
    }
    
    func loadGame(spieler: String, levelNeu: Int) {
        //war meine notwendige Lösung um ein neues Spiel mit der Levelübergabe zu erstellen und Werte zurück zu setzen
        //Standartspiel ist Level 1, für jede weiteres Spiel vom gleichen Spieler wird der Gegnerwert * Level gerechnet
      
         spielerName = spieler
         level = levelNeu
        helden = [Ritter(name: "Siegfried", classes: "Ritter", level: 1, lifePointsMax: 100000, lifePoints: 100000, basicAttack: 1000, basicDefense: 50, alive: true),Elf(name: "Elohir", classes: "Elf", level: 1, lifePointsMax: 50000, lifePoints: 50000, basicAttack: 900, basicDefense: 45, alive: true), Magier(name: "Sariel", classes: "Magier", level: 1,lifePointsMax: 60000, lifePoints: 60000, basicAttack: 800, basicDefense: 45, alive: true)]
        // helden = [ritter, elf, magier]
         gegner = [Drachen(name: "Azrael", classes: "Drache", level: 1,lifePointsMax: 100000, lifePoints: 100000, basicAttack: 1200, basicDefense: 50, alive: true)]
         runden = 1
        //Babydrache aus Array entfernen
        if gegner.count > 1 { gegner.removeLast() }
        //Heiltränke bei neuem Spiel entfernen
        itemBeutel.heiltraenke.removeAll()
        
        return
    }
    
    func gesamtLebenspunkte() -> (livePointsProzentHeld: Int, livePointsProzentGegner: Int) {
        //Lebenspunkte und max Lebenspunkte aller Helden und Gegner werden addiert und in einen Prozentwert errechnet für den Statusbalken
        var aktLivepointsHeld = 0.0
        var aktLivepointsGegner = 0.0
        var maxLivePointsHeld = 0
        var maxLivePointsGegner = 0
        for held in helden {
            aktLivepointsHeld += held.lifePoints
            maxLivePointsHeld += held.lifePointsMax
        }
        for gegner in gegner {
            aktLivepointsGegner += gegner.lifePoints
            maxLivePointsGegner += gegner.lifePointsMax
        }
        //ceil rundet auf die nächstgrößere Ganzzahl auf
        let livePointsProzentHeld = Int(ceil(Double(aktLivepointsHeld) * 100 / Double(maxLivePointsHeld)))
        let livePointsProzentGegner = Int(ceil(Double(aktLivepointsGegner) * 100 / Double(maxLivePointsGegner)))
        
        return (livePointsProzentHeld, livePointsProzentGegner)
    }
    
    func game() {
        //allSatisfy durch recherche gefunden
        //ist eine Higher-Order-Funktion die alle Elemente in einem Array überprüft ob die Bedingung erfüllt ist
        if helden.allSatisfy({ !$0.alive }) {
            print()
            print("     ☠️☠️☠️ Du hast verloren! Spiel ist vorbei ☠️☠️☠️".colorChange("Fehler"))
            print()
            speichereSpielstand()
            winLastGame = false
            menue()
        } else if gegner.allSatisfy({ !$0.alive }) {
            print()
            print("     🏆🏆🏆 Du hast gewonnen! Spiel ist vorbei 🏆🏆🏆".colorChange("Ende"))
            print()
            speichereSpielstand()
            winLastGame = true
            menue()
        } else {
            while true {
                let liveStatus = gesamtLebenspunkte()
                print()
                print("           ❤️‍🔥 ❤️‍🔥 ❤️‍🔥  Runde \(runden) - Level \(level) ❤️‍🔥 ❤️‍🔥 ❤️‍🔥".colorChange("Runde"))
                print()
                print("Helden:".colorChange("Menü") + " \(liveStatus.livePointsProzentHeld.statusbalken)  \(checkImage(typ: 1))")
                print("Gegner:".colorChange("Fehler") + " \(liveStatus.livePointsProzentGegner.statusbalken)  \(checkImage(typ: 2))")
                runden += 1
                fightMenue()
            }
        }
        
    }
    
    func fight() {
        //Tupel Entpackung hab ich ergoggelt
        let (angreifer, verteidiger) = heldenAuswahl()
        //an die Funktion zufallsAngriff (in Charakterklasse)wird übergeben wer zufällig angreifer und zufälliger gegner ist
        angreifer.zufallsAngriff(angreifer: angreifer as! Helden, ziel: verteidiger as! Gegner )
        let lucky = Int.random(in: 1...3)
        //zufälliger Heiltrandrop
        if lucky == 1 {
            fügeKleinenHeiltrankHinzu()
        }
        game()
    }
    
    func heldenAuswahl() -> (Charakter, Charakter) {
        //filtert Helden die noch am Leben sind raus und wählt einen zufällig aus
        let auswahlHeld = helden.filter { $0.alive == true }
        let zufallHeld = Int.random(in: 0..<auswahlHeld.count)
        
        //filtert Gegner die noch am Leben sind raus und wählt einen zufällig aus
        let auswahlGegner = gegner.filter { $0.alive == true }
        let zufallGegner = Int.random(in: 0..<auswahlGegner.count)
        
        return (auswahlHeld[zufallHeld], auswahlGegner[zufallGegner])
    }
    
    func addBabyDrache(ziel: Charakter) {
        //wird in checkAlive in Charakterklasse ausgelöst
        let babyDrache = Babydrachen(name: "Pyros", classes: "Babydrache", level: 1,lifePointsMax: 35000, lifePoints: 35000, basicAttack: 430, basicDefense: 45, alive: true)
        self.gegner.append(babyDrache)
        ziel.lifePoints += 20000
        print("\n 🐲 Der \(babyDrache.description) fliegt zufällig vorbei und lässt vor Schreck einen Drachenpups.  🐲 \n  🐲 Durch deine Verwirrung erholt sich der \(ziel.description) um 20.000 Lebenspunkte.\n Der \(babyDrache.description) schließt sich nun dem Kampf an.  🐲 \n".colorChange("Menü"))
    }
    
    func checkImage(typ: Int) -> String {
        //Symbolbilder hinter Statusleiste. Wenn Charakter tot dann kommt Totenkopf.
        var zustand = ""
        if typ == 1 {
            for held in self.helden {
                if held.classes == "Ritter" {
                    zustand += held.alive ? "🫅🏻 " : "💀 "
                } else if held.classes == "Elf" {
                    zustand += held.alive ? "🧝🏻‍♀️ " : "💀 "
                } else {
                    zustand += held.alive ? "🧙🏼 " : "💀 "
                }
            }
        } else {
            for gegner in self.gegner {
                if gegner.classes == "Drache" {
                    zustand += gegner.alive ? "🐲 " : "💀 "
                } else if gegner.classes == "Babydrache" {
                    zustand += gegner.alive ? "🐉 " : "💀 "
                }
            }
        }
        return zustand
    }
    
    func itemAuswahl() {
        print("Verfügbare Heiltränke:".colorChange("Überschrift1"))
        //Auflistung Heiltränke
        for (index, heiltrank) in itemBeutel.heiltraenke.enumerated() {
            print("\(index + 1). \(heiltrank.groesse)".colorChange("Menü1"))
        }
         //Auswahl Heiltrank
            print("Bitte Trank auswählen: ", terminator: "")
            //für die let index habe ich gemini befragt
            if let eingabe = readLine(), let zahl = Int(eingabe), let index = Int(eingabe), zahl - 1 >= 0 && zahl - 1 < itemBeutel.heiltraenke.count {
                heiltrankHeldAuswahl(groesse: itemBeutel.heiltraenke[zahl - 1].groesse, id: index)
            }
    }
    
    func heiltrankHeldAuswahl(groesse: HeiltrankGroesse, id: Int) {
        print("Für welchen Helden möchtest du Heiltrank Größe (\(groesse)) verwenden?".colorChange("Überschrift1"))
        print("1. Ritter    [\(helden[0].lifePoints) / \(helden[0].lifePointsMax)]".colorChange("Menü1"))
        print("2. Elf    [\(helden[1].lifePoints) / \(helden[1].lifePointsMax)]".colorChange("Menü1"))
        print("3. Magier   [\(helden[2].lifePoints) / \(helden[2].lifePointsMax)]".colorChange("Menü1"))
        print("4. Abbruch ".colorChange("Menü1"))
        print("Bitte Auswahl treffen: ", terminator: "")
        if let eingabe = readLine(), let zahl = Int(eingabe) {
            switch zahl {
                case 1: heiltrankBenutzen(groesse: groesse,id: id, fuer: helden[0])
                case 2: heiltrankBenutzen(groesse: groesse,id: id, fuer: helden[1])
                case 3: heiltrankBenutzen(groesse: groesse,id: id, fuer: helden[2])
                case 4: fightMenue()
                    
                default: print("Den Held gibt es nicht".colorChange("Fehler"))
            }
        }
    }
    
    func heiltrankBenutzen(groesse: HeiltrankGroesse,id: Int , fuer: Charakter) {
        if fuer.lifePoints >= Double(fuer.lifePointsMax) {
            print("Dieser Held ist das blühende Leben, Heiltrank wäre wirkungslos".colorChange("Fehler"))
        } else {
            switch groesse {
                case .klein:
                    fuer.lifePoints += 2000
                    if fuer.alive {
                        print("\(fuer.description) trinkt einen kleinen Heiltrank und erholt sich um 2000 Lebenspunkte!\n".colorChange("Menü"))
                    } else {
                        print("\(fuer.description) betritt das Reich der Lebenden wieder mit 2000 Lebenspunkten\n".colorChange("Menü"))
                        fuer.alive = true
                    }
                case .mittel:
                    fuer.lifePoints += 5000
                    if fuer.alive {
                        print("\(fuer.description) trinkt einen mittleren Heiltrank und erholt sich um 5000 Lebenspunkte!\n".colorChange("Menü"))
                    } else {
                        print("\(fuer.description) betritt das Reich der Lebenden wieder mit 5000 Lebenspunkten\n".colorChange("Menü"))
                        fuer.alive = true
                    }
                case .groß:
                    fuer.lifePoints += 10000
                    if fuer.alive {
                        print("\(fuer.description) trinkt einen mittleren Heiltrank und erholt sich um 10000 Lebenspunkte!\n".colorChange("Menü"))
                    } else {
                        print("\(fuer.description) betritt das Reich der Lebenden wieder mit 10000 Lebenspunkten\n".colorChange("Menü"))
                        fuer.alive = true
                    }
            }
            let id = id - 1
            itemBeutel.heiltraenke.remove(at: id)
            //verhindern dass Lebenspunkte über den maximalen Wert gehen können
            fuer.lifePoints = min(fuer.lifePoints, Double(fuer.lifePointsMax))
        }
    }
    
    func fügeKleinenHeiltrankHinzu() {
        let auswahlMoeglichkeiten = [HeiltrankGroesse.klein, .mittel, .groß]
        let zufallsAuswahl = auswahlMoeglichkeiten.randomElement()!
        let neuerHeiltrank = Heiltrank(groesse: zufallsAuswahl, anzahl: 1)
         itemBeutel.heiltraenke.append(neuerHeiltrank)
        
        switch zufallsAuswahl{
        case .klein:
            print("🍼 Kleinen Heiltrank gefunden! 🍼\nEin kleiner Schluck für zwischendurch. Nicht viel, aber besser als nichts!\n".colorChange("Highlight"))
        case .mittel:
            print("🧃 Mittleren Heiltrank gefunden! 🧃\nEin kräftiger Trank! Das wird deine Wunden heilen.\n".colorChange("Highlight"))
        case .groß:
            print("🍺 Großen Heiltrank gefunden! 🍺\nEin wahrer Lebensretter! Dieser Trank wird dich wieder fit machen.\n".colorChange("Highlight"))
        }
     }
    
    func speichereSpielstand() {
        rangListe.neuerEintrag(name: spielerName, level: level)
    }
    
}
    
    
    

