//
//  CharacterRowItem.swift
//  DevStudio
//
//  Created by Ernest Mwangi on 27/08/2025.
//

import SwiftUI

struct CharacterRowItem: View {
    var character: CharacterModel

    var body: some View {
        HStack{
            AsyncImage(url: character.image) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            } placeholder: {
                ProgressView()
                    .frame(width: 35, height: 35)
            }
            .frame(width: 70, height: 70)

            Text(character.name)
                .font(.headline)
                .padding(.leading, 10)


        }
    }
}

//#Preview {
//    CharacterRowItem()
//}
