//
//  Service .swift
//  RickandMortyApp
//
//  Created by luis ramos on 02/09/2025.
//

import Foundation

protocol RickandMortyServiceProtocol {
    
    func fetchCharacters(completion: @escaping (Result<[character], Error>) -> Void)
    
}

class RickAndMortyService: RickandMortyServiceProtocol {
    
    private let url = "https://rickandmortyapi.com/api/character"
    
    func fetchCharacters(completion: @escaping (Result<[character], Error>) -> Void)
    {
        guard let endpointURL = URL(string: url) else {return}
        
        URLSession.shared.dataTask(with: endpointURL){ data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            if let data = data {
                do {
                    let decoded = try JSONDecoder().decode(characterResponse.self, from: data)
                    completion(.success(decoded.results))
                    
                } catch {
                    completion(.failure(error))
                }
            }
            
            
        }.resume()
        
    }
}
