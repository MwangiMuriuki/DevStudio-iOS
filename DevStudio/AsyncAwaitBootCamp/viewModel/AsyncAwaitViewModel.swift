//
//  AsyncAwaitViewModel.swift
//  DevStudio
//
//  Created by Ernest Mwangi on 27/08/2025.
//

import Foundation

@Observable
class AsyncAwaitViewModel {
    var characters: [CharacterData] = []


    func fetchCharacters() async throws {
        print("Fetching Data....")
        guard let apiUrl = URL(string: "https://rickandmortyapi.com/api/character") else { return }

        do {
            let (data, response) = try await URLSession.shared.data(from: apiUrl)

            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                throw URLError(.badServerResponse)
            }
            
            let decoder = JSONDecoder()
            let decodedData = try decoder.decode(CharactersDataClass.self, from: data)

            self.characters = decodedData.results
            print("Data Loading Success....")
        }
        catch {
            print("Error: \(error.localizedDescription)")
        }

    }

}

//
//func fetchAndProcessData(url: URL) async throws -> Data {
//    let (data, _) = try await URLSession.shared.data(from: url)
//    return data
//}
//
//
//func fetchImage(from url: URL) async throws -> UIImage {
//    let (data, response) = try await URLSession.shared.data(from: url)
//    guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
//        throw URLError(.badServerResponse)
//    }
//    guard let image = UIImage(data: data) else {
//        throw URLError(.cannotDecodeContentData)
//    }
//    return image
//}
