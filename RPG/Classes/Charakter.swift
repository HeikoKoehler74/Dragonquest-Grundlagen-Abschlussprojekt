//
//  Charakter.swift
//  RPG
//
//  Created by Heiko Köhler on 20.01.25.
//

import Foundation

class Charakter: CustomStringConvertible, CheckAlive {
    var name: String //Charname
    var classes: String //Art des Chars
    var level: Int = 1 //Levelschwierigkeit bei mehreren Kampfrunden
    var lifePointsMax: Int //Max Lebenspunkte
    var lifePoints: Double // Lebenspunkte im Kampf
    var basicAttack: Double //Grundangriff
    var basicDefense: Double //Grundverteidigung
    var alive: Bool //am Leben
    var babySpawn: Bool = false
    var rucksack: ItemBeutel
    
    var description: String {
        return "\(classes) \(name)"
        
    }
    
    
    init(name: String, classes: String, level: Int, lifePointsMax: Int, lifePoints: Double, basicAttack: Double, basicDefense: Double, alive: Bool) {
        self.name = name
        self.classes = classes
        self.level = level
        self.lifePointsMax = lifePointsMax
        self.lifePoints = lifePoints
        self.basicAttack = basicAttack
        self.basicDefense = basicDefense
        self.alive = alive
        self.rucksack = ItemBeutel()
    }
    
    func checkAlive(ziel: Charakter) -> String {
        if ziel.lifePoints <= 0 {
            ziel.lifePoints = 0 //notwendig um Fehler im Statusbalken zu umgehen
            ziel.alive = false
            if ziel.classes == "Drache" || ziel.classes == "Babydrache" {
                return " ☠️ \(ziel.description) hat den Angriff nicht überlebt. ☠️ ".colorChange("Fehler")
            } else {
                return " ☠️ Dein \(ziel.description) hat den Angriff nicht überlebt. ☠️ ".colorChange("Fehler")
            }
        } else {
            if ziel.classes == "Drache" && ziel.lifePoints <= Double(ziel.lifePointsMax) / 2 && ziel.babySpawn == false {
                babySpawn = true
                game.addBabyDrache(ziel: ziel)
            }
            
            return "\(ziel.classes) Lebenspunkte: [".colorChange("Textfeld") + "\(ziel.lifePoints.ganzZahl) / \(ziel.lifePointsMax)".colorChange("Status") + "]".colorChange("Textfeld")
        }
    }
    
    func zufallsAngriff(angreifer: Helden, ziel: Gegner) {
        //bei dieser Funktion habe ich mit Hilfe von Gemini gearbeitet. Funktionsweise ist mir aber klar
        switch angreifer {
            case let ritter as Ritter:
                let angriffe: [() -> Void] = [
                    { ritter.donnerschlag(ziel: ziel) },
                    { ritter.basisAttackHeld(ziel: ziel) }
                ]
                angriffe.randomElement()?()
            case let elf as Elf:
                let angriffe: [() -> Void] = [
                    { elf.hinterhalt(ziel: ziel) },
                    { elf.basisAttackHeld(ziel: ziel) }
                ]
                angriffe.randomElement()?()
            case let magier as Magier:
                let angriffe: [() -> Void] = [
                    { magier.heilung(ziel: ziel) },
                    { magier.basisAttackHeld(ziel: ziel) }
                ]
                angriffe.randomElement()?()
            default:
                print("Irgendwas passt hier nicht".colorChange("Fehler"))
        }
    }
    
    func konterAngriff(angreifer: Gegner, ziel: Helden, faktor: Double) {
        if angreifer.alive {
            switch angreifer {
                case let drache as Drachen:
                    let angriffe: [() -> Void] = [
                        { drache.basisAttackGegner(ziel: ziel, faktor: faktor) },
                        { drache.flügelSchlag(ziel: ziel, faktor: faktor) },
                        { drache.drachenAtem(faktor: faktor) }
                    ]
                    angriffe.randomElement()?()
                case let baby as Babydrachen:
                    let angriffe: [() -> Void] = [
                        { baby.basisAttackGegner(ziel: ziel, faktor: faktor) },
                        { baby.basisAttackGegner(ziel: ziel, faktor: faktor) }
                    ]
                    angriffe.randomElement()?()
                default:
                    print("Irgendwas passt hier nicht".colorChange("Fehler"))
            }
        }
        
    }
}

