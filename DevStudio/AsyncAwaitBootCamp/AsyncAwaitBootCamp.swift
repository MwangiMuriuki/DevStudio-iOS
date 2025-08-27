//
//  AsyncAwaitBootCamp.swift
//  DevStudio
//
//  Created by Ernest Mwangi on 27/08/2025.
//

import SwiftUI


/// Fetching data from the Rick and Morty API using Compose
struct AsyncAwaitBootCamp: View {

    var viewModel = AsyncAwaitViewModel()

    var body: some View {
        NavigationStack {
            VStack {
                List(viewModel.characters) { character in
                    CharacterSingleItem(character: character)
                }
            }
            .navigationTitle("Async/Await Bootcamp")
            .navigationBarTitleDisplayMode(.inline)
        }
        .onAppear {
            Task {
                try await viewModel.fetchCharacters()
            }
        }

    }
}

#Preview {
    AsyncAwaitBootCamp()
}
