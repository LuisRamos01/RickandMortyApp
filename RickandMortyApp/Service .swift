//
//  Service .swift
//  RickandMortyApp
//
//  Created by luis ramos on 02/09/2025.
//

import Foundation

protocol RickAndMortyServiceProtocol {
    func fetchCharacters(completion: @escaping (Result<[Character], Error>) -> Void)
}

class RickAndMortyService: RickAndMortyServiceProtocol {
    private let url = "https://rickandmortyapi.com/api/character"
    
    func fetchCharacters(completion: @escaping (Result<[Character], Error>) -> Void) {
        guard let endpointURL = URL(string: url) else { return }
        
        URLSession.shared.dataTask(with: endpointURL) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "RickAndMortyService", code: -1, userInfo: [NSLocalizedDescriptionKey: "No data received"])))
                return
            }
            
            do {
                let decoded = try JSONDecoder().decode(CharacterResponse.self, from: data)
                completion(.success(decoded.results))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
}
