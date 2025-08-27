//
//  CharactersDataClass.swift
//  DevStudio
//
//  Created by Ernest Mwangi on 27/08/2025.
//

import Foundation


struct CharactersDataClass: Codable {
    let results: [CharacterData]
}

struct CharacterData: Codable, Identifiable {
    let id: Int
    let name: String
    let image: URL
}
