//
//  Rangliste.swift
//  RPG
//
//  Created by Heiko Köhler on 24.01.25.
//

import Foundation

class Rangliste {
    var liste: [RanglistenEintrag] = []
    
    func neuerEintrag(name: String, level: Int) {
        //prüfen ob der Spieler schon gespeichert wurde und wenn ja an welcher Stelle im Array
        if let index = liste.firstIndex(where: { $0.name == name }) {
            if level > liste[index].hoechsteLevel {
                liste[index].hoechsteLevel = level
            }
            liste[index].gespielteSpiele += 1
        } else {
            let neuerEintrag = RanglistenEintrag(name: name, hoechsteLevel: level, gespielteSpiele: 1)
            liste.append(neuerEintrag)
        }
    }
    
    func rangListeSortiert() {
        let sortierteRangliste = liste.sorted { $0.hoechsteLevel > $1.hoechsteLevel }
        print()
        print("         🏆 🏆 🏆 Rangliste 🏆 🏆 🏆 ")
        print()
        print(" Platz        Name           Höchstes Level         Spiele")
        for (index, liste) in sortierteRangliste.enumerated() {
            print(" \(index + 1).           \(liste.name)                  \(liste.hoechsteLevel)                  \(liste.gespielteSpiele)")
        }
    }
}


