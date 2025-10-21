//
//  Model.swift
//  RickandMortyApp
//
//  Created by luis ramos on 02/09/2025.
//

import Foundation

struct CharacterResponse: Codable {
    let results: [Character]
}

struct Character: Codable, Identifiable {
    let id: Int
    let name: String
    let image: String
    let species: String
    let status: String
    let gender: String
}
