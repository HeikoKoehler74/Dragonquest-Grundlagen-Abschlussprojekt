//
//  Ritter.swift
//  RPG
//
//  Created by Heiko Köhler on 21.01.25.
//

import Foundation

class Ritter: Helden {
    func donnerschlag(ziel: Gegner) {
        let faktor = faktorHeld()
        let schaden: Double = basicAttack * faktor * 3
        let verteidigung: Double = ziel.basicDefense * ziel.faktorGegner() * Double(game.level)
        ziel.lifePoints -= schaden
        ziel.lifePoints += verteidigung
        print("Der \(self.description) trifft den \(ziel.description) mit einem Donnerschlag und macht \((schaden - verteidigung).ganzZahl) Schaden".colorChange("Schaden"))
        print(ziel.checkAlive(ziel: ziel))
        ziel.konterAngriff(angreifer: ziel, ziel: self, faktor: faktor)
    }
}
