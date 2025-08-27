//
//  CharactersViewModel.swift
//  DevStudio
//
//  Created by Ernest Mwangi on 27/08/2025.
//

import Foundation
import Combine

@Observable
class CharactersViewModel {
    var characters: [CharacterModel] = []
    var subsriptions =  Set<AnyCancellable>() // Store Combine Subsriptions

    func fetchCharacters() {
        guard let apiUrl = URL(string: "https://rickandmortyapi.com/api/character") else { return }

//        URLSession.shared.dataTaskPublisher(for: apiUrl)
//            .map(\.data)
//            .decode(type: CharacterResponse.self, decoder: JSONDecoder())
//            .receive(on: DispatchQueue.main)
//            .sink(receiveCompletion: { _ in
//            }, receiveValue: { [weak self] response in
//                self?.characters = response.results
//            })

        URLSession.shared.dataTaskPublisher(for: apiUrl)
            .map{$0.data}
            .decode(type: CharacterResponse.self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { completion in
                switch completion {
                case .failure(let error):
                    print("Error: \(error.localizedDescription)")
                case .finished:
                    print("Data Fetched Successfully")
                }
            }, receiveValue: { [weak self] decodedData in
                self?.characters = decodedData.results
            })
            .store(in: &subsriptions)

    }

}
