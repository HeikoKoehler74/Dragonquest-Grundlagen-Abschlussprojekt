//
//  Drache.swift
//  RPG
//
//  Created by Heiko Köhler on 21.01.25.
//

import Foundation

class Drachen: Gegner {
    
    func flügelSchlag(ziel: Helden, faktor: Double) {
        //SPezialfähigkeit Soloschaden
        var faktorNeu = faktor
        if faktorNeu > 2 { faktorNeu = 2 }
        let schaden: Double = basicAttack * faktorGegner() * 3 * Double(level)
        let verteidigung: Double = ziel.basicDefense * faktorNeu
        ziel.lifePoints -= schaden
        ziel.lifePoints += verteidigung
        print("Der \(self.description) kontert mit einem Flügelschlag und macht \((schaden - verteidigung).ganzZahl) Schaden beim \(ziel.description).".colorChange("Schaden"))
        print(ziel.checkAlive(ziel: ziel))
        
    }
    
    func drachenAtem(faktor: Double) {
        //Flächenangriff, Schaden bei allen Helden
        print("Der \(self.description) kontert mit einer Flammenwolke und greift alle lebenden Helden an.".colorChange("Schaden"))
        for held in game.helden {
            var faktorNeu = faktor
            if faktorNeu > 2 { faktorNeu = 2 }
            if held.alive {
                let schaden: Double = basicAttack * faktorGegner() * 3 * Double(level)
                let verteidigung: Double = held.basicDefense * faktorNeu
                held.lifePoints -= schaden
                held.lifePoints += verteidigung
                print(" * \((schaden - verteidigung).ganzZahl) Schaden beim \(held.description).".colorChange("Schaden"))
                print(held.checkAlive(ziel: held))
            }
        }
        print()
        

    }
    

}
