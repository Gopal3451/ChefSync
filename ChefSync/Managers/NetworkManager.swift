//
//  NetworkManager.swift
//  ChefSync
//
//  Created by Gopal Kumar on 04/11/26.
//

import Foundation

class NetworkManager {
    enum NetworkError: Error {
        case invalidURL
        case decodingFailed
        case serverError
    }
    
    func fetchRecipes(query: String = "") async throws -> [RecipeAPIResponse] {
        // An empty query becomes "a", so we have something to show by default.
        let searchQuery = query.isEmpty ? "a" : query
        
        var components = URLComponents(string: "https://www.themealdb.com/api/json/v1/1/search.php")
        components?.queryItems = [URLQueryItem(name: "s", value: searchQuery)]
        guard let url = components?.url else { throw NetworkError.invalidURL }
                    
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode)  else {
            throw NetworkError.serverError
        }
        
        
        return try JSONDecoder().decode(RecipeResponse.self, from: data).meals ?? []
    }
}
