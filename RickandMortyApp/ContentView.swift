//
//  ContentView.swift
//  RickandMortyApp
//
//  Created by luis ramos on 01/09/2025.
//

import SwiftUI

struct CharactersListView: View {
    @StateObject private var viewModel = characterViewModel()
    
    var body: some View {
        NavigationView {
            List(viewModel.characters) { character in
                NavigationLink(destination: CharacterDetailView(character: character)) {
                    HStack {
                        AsyncImage(url: URL(string: character.image)) { image in
                            image.resizable()
                                 .scaledToFill()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 60, height: 60)
                        .clipShape(Circle())
                        
                        VStack(alignment: .leading) {
                            Text(character.name)
                                .font(.headline)
                            Text(character.species)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                    }
                }
            }
            .navigationTitle("Rick & Morty")
            .onAppear {
                viewModel.getCharacters()
            }
        }
    }
}
