//
//  CombineBootCamp.swift
//  DevStudio
//
//  Created by Ernest Mwangi on 27/08/2025.
//

import SwiftUI

/// Fetching data from the Rick and Morty API using Compose
struct CombineBootCamp: View {
    var viewModel = CharactersViewModel()

    var body: some View {
        NavigationStack {
            VStack {

                List(viewModel.characters) { character in
                    CharacterRowItem(character: character)
                }

            }
            .navigationTitle("Combine Bootcamp")               
            .navigationBarTitleDisplayMode(.inline)
        }
        .onAppear {
            viewModel.fetchCharacters()
        }
    }
}

#Preview {
    CombineBootCamp()
}
