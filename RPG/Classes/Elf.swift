//
//  Elf.swift
//  RPG
//
//  Created by Heiko Köhler on 21.01.25.
//

import Foundation

class Elf: Helden {
    func hinterhalt(ziel: Gegner) {
        //Standartattacke für alle Helden
        let faktor = faktorHeld()
        let schaden: Double = basicAttack * faktor * 3
        let verteidigung: Double = ziel.basicDefense * ziel.faktorGegner() * Double(game.level)
        ziel.lifePoints -= schaden
        ziel.lifePoints += verteidigung
        print("Der \(self.description) schleicht sich an den \(ziel.description) von hinten an und macht \((schaden - verteidigung).ganzZahl) Schaden".colorChange("Schaden"))
        print(ziel.checkAlive(ziel: ziel))
        ziel.konterAngriff(angreifer: ziel, ziel: self, faktor: faktor)
    }
}
