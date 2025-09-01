//
//  Protocols.swift
//  RPG
//
//  Created by Heiko Köhler on 20.01.25.
//

import Foundation



protocol CustomStringConvertible {
        var description: String { get }
}

protocol CheckAlive {
    func checkAlive(ziel: Charakter) -> String
}

    
