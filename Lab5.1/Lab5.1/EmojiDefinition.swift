//
//  EmojiDefinition.swift
//  Lab5.1
//
//  Created by radin on 2026-03-23.
//

import Foundation

struct EmojiEntry: Identifiable {
    let id = UUID() // Identifiable requirement
    let emoji: String
    let meaning: String
}
