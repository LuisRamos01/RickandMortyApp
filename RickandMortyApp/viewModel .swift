//
//  viewModel .swift
//  RickandMortyApp
//
//  Created by luis ramos on 03/09/2025.
//

import Foundation

class characterViewModel: ObservableObject {
    @Published var characters: [character] = []
    @Published var isLoading = false
    
    private let service: RickandMortyServiceProtocol
    
    init(service: RickandMortyServiceProtocol = RickAndMortyService()) {
        self.service = service
    }
    func getCharacters() {
        isLoading = true
        service.fetchCharacters { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let data):
                    self?.characters = data
                case .failure(let error):
                    print("Error: \(error.localizedDescription)")
                }
            }
        }
    }
}
