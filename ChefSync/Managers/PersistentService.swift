//
//  PersistentService.swift
//  ChefSync
//
//  Created by Gopal Kumar on 04/11/26.
//

import Foundation
import SwiftData

class PersistentService {
    private let modelContext: ModelContext
    private let networkManager = NetworkManager()
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    func fetchAndSaveRecipes(query: String = "") async throws {
        let searchQuery = query.isEmpty ? "a" : query
        let fetchedRecipes = try await networkManager.fetchRecipes(query: searchQuery)
        
        // Keep cached data if the search returns nothing
        guard !fetchedRecipes.isEmpty else { return }
        
        // Preserve favorites, since inserting overwrites saved recipes
        let favorites = try modelContext.fetch(
            FetchDescriptor<RecipeItem>(predicate: #Predicate { $0.isFavorite })
        )
        let favoriteIDs = Set(favorites.map(\.id))
        
        for recipe in fetchedRecipes {
            let newItem = RecipeItem(
                id: recipe.id,
                name: recipe.name,
                category: recipe.category ?? "Unknown",
                area: recipe.area ?? "Unknown",
                instructions: recipe.instructions ?? "No instructions provided.",
                thumbnail: recipe.thumbnail ?? "",
                isFavorite: favoriteIDs.contains(recipe.id)
            )
            
            modelContext.insert(newItem)
        }
        
        try modelContext.save()
    }
}
