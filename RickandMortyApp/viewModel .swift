//
//  viewModel .swift
//  RickandMortyApp
//
//  Created by luis ramos on 03/09/2025.
//

import Foundation

enum LoadState: Equatable {
    case idle
    case loading
    case loaded
    case error(String)
}

class CharacterViewModel: ObservableObject {
    @Published var characters: [Character] = []
    @Published var state: LoadState = .idle
    @Published var searchQuery: String = ""
    
    private let service: RickAndMortyServiceProtocol
    
    init(service: RickAndMortyServiceProtocol = RickAndMortyService()) {
        self.service = service
    }
    
    var filteredCharacters: [Character] {
        let trimmed = searchQuery.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return characters }
        let q = trimmed.lowercased()
        return characters.filter { character in
            character.name.lowercased().contains(q) || character.species.lowercased().contains(q)
        }
    }
    
    func getCharacters() {
        state = .loading
        service.fetchCharacters { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let data):
                    self?.characters = data
                    self?.state = .loaded
                case .failure(let error):
                    self?.state = .error(error.localizedDescription)
                }
            }
        }
    }
    
    func refresh() {
        getCharacters()
    }
}
