//
//  Helden.swift
//  RPG
//
//  Created by Heiko Köhler on 21.01.25.
//

import Foundation

class Helden: Charakter {
    
    /*
     Schadensmultiplikator anhand von einer Zufallszahl und einer eingegebenen Zahl berechnen
     je näher die vom Spieler eingegebene Zahl an der Zufallszahl liegt umso höher der Schaden am Gegner. Werte zwischen 1.1 und 2 möglich.
     abs() nach recherche gefunden, gibt immer absolute Zahl(positiv) zurück
    */
    func faktorHeld() -> Double {
        let zufallsZahl: Int = Int.random(in: 1...10)
        var spielerZahl: Int?
        var faktorHeld: Double
        print("Bitte Zahl von 1 bis 10 eingeben: ", terminator: "")
        while true {
            if let spielerEingabe = readLine(), let zahl = Int(spielerEingabe), zahl >= 1 && zahl <= 10 || zahl == 666 {
               
                    spielerZahl = zahl
                    break
                
            } else {
                print("Ungültige Eingabe. Bitte gib eine Zahl zwischen 1 und 10 ein:".colorChange("Fehler"), terminator: "")
            }
        }
        
        if spielerZahl == 666 {
            faktorHeld = 50.0
            print("Göttlicher Schlag".colorChange("Highlight"))
        } else {
            faktorHeld = Double(10 - abs(zufallsZahl - spielerZahl!))
            faktorHeld = faktorHeld / 10 + 1
            print()
            print("Schadensfaktor wird berechnet".colorChange("Schadenberechnen"),terminator: "")
            //wird leider vom Terminal nicht umgesetzt
            for _ in 1...3 {
                Thread.sleep(forTimeInterval: 0.3)
                print(".".colorChange("Schadenberechnen"),terminator: "")
            }
            print("\nSpielereingabe: \(spielerZahl ?? -11), Zufallszahl: \(zufallsZahl)".colorChange("Schadenberechnen"))
            print("Differenz Zufallszahl zu Spielerzahl = \(abs(zufallsZahl - (spielerZahl ?? -11)))".colorChange("Schadenberechnen"))
            print("Schadensfaktor: (\(faktorHeld)) = 2 - \(abs(zufallsZahl - (spielerZahl ?? -11))) / 10".colorChange("Schadenberechnen"))
            print()
            sleep(2)
        }
       return faktorHeld
    }
    
    func basisAttackHeld(ziel: Gegner) {
        //Standartattacke für alle Helden
        let faktor = faktorHeld()
        let schaden: Double = basicAttack * faktor
        let verteidigung: Double = ziel.basicDefense * ziel.faktorGegner() * Double(game.level)
        ziel.lifePoints -= schaden
        ziel.lifePoints += verteidigung
        print("Der \(self.description) trifft den \(ziel.description) und macht \((schaden - verteidigung).ganzZahl) Schaden".colorChange("Schaden"))
        print(ziel.checkAlive(ziel: ziel))
        ziel.konterAngriff(angreifer: ziel, ziel: self, faktor: faktor)
    }
    
//    func heiltrankNutzen(groesse: HeiltrankGroesse) {
//        rucksack.nutzeHeiltrank(groesse: groesse)
//        self.lifePoints += 100
//    }
}
