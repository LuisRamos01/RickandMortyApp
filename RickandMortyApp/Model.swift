//
//  Model.swift
//  RickandMortyApp
//
//  Created by luis ramos on 02/09/2025.
//

import Foundation

struct   characterResponse: Codable {
    let results: [character]
}

struct character: Codable, Identifiable {
    
    let id: Int
    let name: String
    let image: String
    let species: String
    let status: String
    let gender: String
}
