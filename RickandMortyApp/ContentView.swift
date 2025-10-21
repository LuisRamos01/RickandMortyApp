//
//  ContentView.swift
//  RickandMortyApp
//
//  Created by luis ramos on 01/09/2025.
//

import SwiftUI

enum Theme {
    static let spacingS: CGFloat = 8
    static let spacingM: CGFloat = 12
    static let spacingL: CGFloat = 20
    static let cornerRadius: CGFloat = 16
}

struct StatusBadge: View {
    let status: String
    private var color: Color {
        switch status.lowercased() {
        case "alive": return .green
        case "dead": return .red
        default: return .gray
        }
    }
    var body: some View {
        Text(status)
            .font(.caption2.weight(.semibold))
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(Capsule().fill(color.opacity(0.95)))
            .foregroundColor(.white)
            .accessibilityLabel("Estado \(status)")
    }
}

struct SkeletonCardView: View {
    var body: some View {
        RoundedRectangle(cornerRadius: Theme.cornerRadius, style: .continuous)
            .fill(Color.gray.opacity(0.2))
            .frame(height: 180)
            .redacted(reason: .placeholder)
    }
}

struct EmptyStateView: View {
    let title: String
    let subtitle: String
    var body: some View {
        VStack(spacing: Theme.spacingS) {
            Image(systemName: "person.3.sequence")
                .font(.system(size: 44))
                .foregroundColor(.secondary)
            Text(title)
                .font(.headline)
            Text(subtitle)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
    }
}

struct ErrorView: View {
    let message: String
    let retry: () -> Void
    var body: some View {
        VStack(spacing: Theme.spacingM) {
            Image(systemName: "wifi.exclamationmark")
                .font(.system(size: 44))
                .foregroundColor(.orange)
            Text("No pudimos cargar")
                .font(.headline)
            Text(message)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
            Button(action: retry) {
                Label("Reintentar", systemImage: "arrow.clockwise")
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

struct CharacterCardView: View {
    let character: Character
    var body: some View {
        ZStack {
            AsyncImage(url: URL(string: character.image)) { phase in
                if let image = phase.image {
                    image
                        .resizable()
                        .scaledToFill()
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
            .frame(height: 180)
            .frame(maxWidth: .infinity)
            .clipped()
            
            VStack {
                Spacer()
                LinearGradient(
                    colors: [Color.black.opacity(0.0), Color.black.opacity(0.65)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 100)
                .frame(maxWidth: .infinity)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                StatusBadge(status: character.status.uppercased())
                    .padding([.top, .leading], 10)
                Spacer()
                VStack(alignment: .leading, spacing: 2) {
                    Text(character.name)
                        .font(.headline)
                        .foregroundColor(.white)
                        .lineLimit(1)
                    Text(character.species)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.85))
                        .lineLimit(1)
                }
                .padding(12)
            }
        }
        .background(
            RoundedRectangle(cornerRadius: Theme.cornerRadius, style: .continuous)
                .fill(Color(.secondarySystemBackground))
        )
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadius, style: .continuous))
        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(character.name), \(character.species), estado \(character.status)")
    }
}

struct CharactersListView: View {
    @StateObject private var viewModel = CharacterViewModel()
    private let columns = [
        GridItem(.flexible(), spacing: Theme.spacingM),
        GridItem(.flexible(), spacing: Theme.spacingM)
    ]
    
    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .idle, .loading:
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: Theme.spacingM) {
                            ForEach(0..<6, id: \.self) { _ in
                                SkeletonCardView()
                            }
                        }
                        .padding(Theme.spacingM)
                    }
                case .error(let message):
                    ErrorView(message: message) {
                        viewModel.getCharacters()
                    }
                    .padding()
                case .loaded:
                    contentGrid
                }
            }
            .navigationTitle("Rick & Morty")
        }
        .searchable(text: $viewModel.searchQuery, placement: .navigationBarDrawer(displayMode: .always), prompt: "Buscar personajes")
        .onAppear {
            if case .idle = viewModel.state {
                viewModel.getCharacters()
            }
        }
    }
    
    private var contentGrid: some View {
        ScrollView {
            if viewModel.filteredCharacters.isEmpty {
                EmptyStateView(title: "Sin resultados", subtitle: "No encontramos personajes que coincidan.")
                    .padding(.top, Theme.spacingL)
            } else {
                LazyVGrid(columns: columns, spacing: Theme.spacingM) {
                    ForEach(viewModel.filteredCharacters) { character in
                        NavigationLink(destination: CharacterDetailView(character: character)) {
                            CharacterCardView(character: character)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(Theme.spacingM)
            }
        }
        .refreshable {
            viewModel.refresh()
        }
        .animation(.spring(), value: viewModel.filteredCharacters.count)
    }
}
