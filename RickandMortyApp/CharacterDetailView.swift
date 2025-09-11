//
//  Detailview.swift
//  RickandMortyApp
//
//  Created by luis ramos on 05/09/2025.
//

import SwiftUI

struct CharacterDetailView: View {
    let character: character
    
    var body: some View {
        VStack {
            AsyncImage(url: URL(string: character.image)) { image in
                image.resizable()
                     .scaledToFit()
            } placeholder: {
                ProgressView()
            }
            .frame(height: 300)
            
            Text(character.name)
                .font(.largeTitle)
                .padding()
            
            Text("Status: \(character.status)")
                .font(.title2)
            
            Text("Species: \(character.species)")
                .font(.title3)
            
            Text("Gender: \(character.gender)")
                .font(.title3)
                .foregroundColor(.gray)
            
            Spacer()
        }
        .padding()
        .navigationTitle(character.name)
    }
}
