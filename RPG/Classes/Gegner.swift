//
//  Gegner.swift
//  RPG
//
//  Created by Heiko Köhler on 21.01.25.
//

import Foundation

class Gegner: Charakter {
    /*
     Gegner bekommen einen Verteidigungsfaktor der per Zufall zwischen 1,1 und 2 erstellt wird
     */
    func faktorGegner() -> Double {
        let zufallsZahl: Int = Int.random(in: 1...10)
        var faktorGegner: Double = Double(10 - zufallsZahl)
        faktorGegner = faktorGegner / 10 + 1
       // print("Schadensfaktor: \(faktorGegner), Zufallszahl: \(zufallsZahl)")
        return faktorGegner
    }
    
    func basisAttackGegner(ziel: Helden, faktor: Double) {
        //Standartattacke für alle Gegner
        var faktorNeu = faktor
        if faktorNeu > 2 { faktorNeu = 2 }
        let schaden: Double = basicAttack * faktorGegner() * Double(game.level)
        let verteidigung: Double = ziel.basicDefense * faktorNeu
        ziel.lifePoints -= schaden
        ziel.lifePoints += verteidigung
        print("Der \(self.description) kontert und trifft den \(ziel.description) und macht \((schaden - verteidigung).ganzZahl) Schaden".colorChange("Schaden"))
        print(ziel.checkAlive(ziel: ziel))
    }
}
