//
//  Magier.swift
//  RPG
//
//  Created by Heiko Köhler on 21.01.25.
//

import Foundation

class Magier: Helden {
    func heilung(ziel: Gegner) {
        //Heilung für alle verbündete
        let (heldZumHeilen, _) = game.heldenAuswahl()
        
        let faktor = faktorHeld()
        let schaden: Double = basicAttack * faktor * 2
        if heldZumHeilen.lifePoints == Double(heldZumHeilen.lifePointsMax) {
            print("Der \(self.description) hat einen Heilzauber auf \(heldZumHeilen.description) angewendet aber dieser war wirkungslos".colorChange("Fehler"))
        } else if heldZumHeilen.lifePoints + schaden > Double(heldZumHeilen.lifePointsMax) {
            heldZumHeilen.lifePoints = Double(heldZumHeilen.lifePointsMax)
            print("Der \(self.description) hat einen Heilzauber auf \(heldZumHeilen.description) angewendet und ihn vollständig geheilt".colorChange("Heilen"))
            print(ziel.checkAlive(ziel: heldZumHeilen))
        } else {
            heldZumHeilen.lifePoints += schaden
            print("Der \(self.description) hat einen Heilzauber auf \(heldZumHeilen.description) angewendet und ihn um \(schaden) Lebenspunkte geheilt".colorChange("Heilen"))
            print(ziel.checkAlive(ziel: heldZumHeilen))
        }
        ziel.konterAngriff(angreifer: ziel, ziel: self, faktor: faktor)
    }
}
