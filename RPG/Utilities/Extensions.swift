//
//  Extensions.swift
//  RPG
//
//  Created by Heiko Köhler on 20.01.25.
//

import Foundation

extension Double {
    var ganzZahl: Int {
        return Int(self)
    }
}

extension Int {
    var statusbalken: String {
        /*beim Aufruf von Statusbalken wird ein Prozentsatz übergeben welcher sich aus den aktuellen Lebenspunkte und den maximalen Lebenspunkten errechnet
         aller 5 Prozent wird 1 rotes Herz vergeben, bei 100% also maximal 20 rote Herzen
         die Anzahl wir von den maximal 20 Herzen abgezogen und als graue Herzen gespeichert
         unter 5% wird trotzdem mindestens 1 rotes Herz gesetzt
         als return wird dann das ❤️ so oft wiederholt wie roteHerzen gespeichert sind und danach die grauenHerzen
         */
        let maxHerzen = 20
        var roteHerzen = self / 5
        if roteHerzen == 0 {
            roteHerzen += 1
        }
        let graueHerzen = maxHerzen - roteHerzen

        return String(repeating: "❤️\u{2009}", count: roteHerzen) +
               String(repeating: "🩶", count: graueHerzen) +
               String(" \(self) %")
        
    }
}

extension String {
    func colorChange(_ typ: String) -> String {
        let auffüllen = 70 - self.count
        let auffüllen2 = 40 - self.count
        if typ == "Überschrift" {
            return "\(weißback)\(red)\(bold)\(self)\(reset)"
        } else if typ == "Überschrift1" {
            return "\(weißback)\(red)\(bold)\(self)\(String(repeating: " ", count: auffüllen - 1))\(reset)"
        } else if typ == "Menü1" {
            return "\(grauback)\(orange)\(self)\(String(repeating: " ", count: auffüllen - 1))\(reset)"
        } else if typ == "Fehler1" {
            return "\(grauback)\(red)\(self)\(String(repeating: " ", count: auffüllen - 1))\(reset)"
        } else if typ == "Überschrift2" {
            return "\(weißback)\(red)\(bold)\(self)\(String(repeating: " ", count: auffüllen2))\(reset)"
        } else if typ == "Menü2" {
            return "\(grauback)\(orange)\(self)\(String(repeating: " ", count: auffüllen2))\(reset)"
        } else if typ == "Fehler2" {
            return "\(grauback)\(red)\(self)\(String(repeating: " ", count: auffüllen2))\(reset)"
        } else if typ == "Textfeld" {
            return "\(orange)\(self)\(reset)"
        } else if typ == "Menü" {
            return "\(green)\(self)\(reset)"
        } else if typ == "Fehler" {
            return "\(red)\(self)\(reset)"
        } else if typ == "Ende" {
            return "\(gelb)\(self)\(reset)"
        } else if typ == "Highlight" {
            return "\(blinken)\(magenta)\(self)\(reset)"
        } else if typ == "Runde" {
            return "\(blue)\(self)\(reset)"
        } else if typ == "Schadenberechnen" {
            return "\(lightgrey)\(self)\(reset)"
        } else if typ == "Schaden" {
            return "\(schaden)\(self)\(reset)"
        } else if typ == "Heilen" {
            return "\(heilen)\(self)\(reset)"
        } else if typ == "Status" {
            return "\(status)\(self)\(reset)"
        }
        return self
    }
}

