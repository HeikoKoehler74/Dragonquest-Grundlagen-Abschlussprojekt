//
//  Babydrache.swift
//  RPG
//
//  Created by Heiko Köhler on 21.01.25.
//

import Foundation

class Babydrachen: Gegner {
    
    func drachenPups(ziel: Helden, faktor: Double) {
        //SPezialfähigkeit Soloschaden
        var faktorNeu = faktor
        if faktorNeu > 2 { faktorNeu = 2 }
        let schaden: Double = basicAttack * faktorGegner() * 3 * Double(level)
        let verteidigung: Double = ziel.basicDefense * faktorNeu
        ziel.lifePoints -= schaden
        ziel.lifePoints += verteidigung
        print("Der \(self.description) kontert mit einem Drachenpups und macht \((schaden - verteidigung).ganzZahl) Schaden beim \(ziel.description).".colorChange("Schaden"))
        print(ziel.checkAlive(ziel: ziel))
    }
    

}
