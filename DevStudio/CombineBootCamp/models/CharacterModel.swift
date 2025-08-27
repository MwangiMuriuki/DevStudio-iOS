//
//  CharacterModel.swift
//  DevStudio
//
//  Created by Ernest Mwangi on 27/08/2025.
//

import Foundation

//From the Rick and Morty API
//https://rickandmortyapi.com/api/character

struct CharacterResponse: Codable {
    let results: [CharacterModel]
}

struct CharacterModel: Codable, Identifiable {
    let id: Int
    let name: String
    let image: URL
}
