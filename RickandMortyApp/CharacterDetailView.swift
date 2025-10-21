//
//  Detailview.swift
//  RickandMortyApp
//
//  Created by luis ramos on 05/09/2025.
//

import SwiftUI

struct CharacterDetailView: View {
    let character: Character
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                header
                info
            }
        }
        .navigationTitle(character.name)
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private var header: some View {
        ZStack(alignment: .bottomLeading) {
            AsyncImage(url: URL(string: character.image)) { phase in
                if let image = phase.image {
                    image.resizable().scaledToFill()
                } else if phase.error != nil {
                    Color.gray.opacity(0.2)
                        .overlay(
                            Image(systemName: "exclamationmark.triangle")
                                .imageScale(.large)
                                .foregroundColor(.orange)
                        )
                } else {
                    Color.gray.opacity(0.2)
                }
            }
            .frame(height: 320)
            .frame(maxWidth: .infinity)
            .clipped()
            
            LinearGradient(
                colors: [Color.black.opacity(0.0), Color.black.opacity(0.65)],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 160)
            
            VStack(alignment: .leading, spacing: 8) {
                StatusBadge(status: character.status.uppercased())
                Text(character.name)
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)
                    .lineLimit(2)
                Text(character.species)
                    .font(.headline)
                    .foregroundColor(.white.opacity(0.85))
            }
            .padding(16)
        }
    }
    
    private var info: some View {
        VStack(spacing: Theme.spacingM) {
            HStack(spacing: Theme.spacingL) {
                Label(character.status, systemImage: "heart.text.square")
                Label(character.gender, systemImage: "person.fill")
            }
            .font(.subheadline)
            .foregroundColor(.secondary)
            .frame(maxWidth: .infinity, alignment: .leading)
            
            Divider()
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Detalles")
                    .font(.headline)
                HStack {
                    Text("Especie")
                        .foregroundColor(.secondary)
                    Spacer()
                    Text(character.species)
                }
                HStack {
                    Text("Género")
                        .foregroundColor(.secondary)
                    Spacer()
                    Text(character.gender)
                }
                HStack {
                    Text("Estado")
                        .foregroundColor(.secondary)
                    Spacer()
                    Text(character.status)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: Theme.cornerRadius, style: .continuous)
                .fill(Color(.secondarySystemBackground))
        )
        .padding()
    }
}
