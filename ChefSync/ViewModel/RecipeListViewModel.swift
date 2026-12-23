//
//  RecipeListViewModel.swift
//  ChefSync
//
//  Created by Gopal Kumar on 04/11/26.
//

import Foundation
import SwiftData

@Observable
@MainActor
class RecipeListViewModel {
    
    var recipes: [RecipeItem] = []
    var isLoading: Bool = false
    var errorMessage: String? = nil
    var isDatabaseEmpty: Bool = true
    var categories: [String] = []
    
    func loadRecipes(from modelContext: ModelContext, searchString: String = "", category: String? = nil, showFavoritesOnly: Bool = false) {
        
        let descriptor = FetchDescriptor<RecipeItem>(sortBy: [SortDescriptor(\.name)])
        
        do {
            let allRecipes = try modelContext.fetch(descriptor)
            isDatabaseEmpty = allRecipes.isEmpty
            categories = Array(Set(allRecipes.map { $0.category })).sorted()
            
            ///Instead of hitting the network every time a user types in the search bar, it filters through the already-downloaded list instantly in memory.
            recipes = allRecipes.filter{ recipe in
                let matchesSearch = searchString.isEmpty || recipe.name.localizedCaseInsensitiveContains(searchString) || recipe.category.localizedCaseInsensitiveContains(searchString)
                
                let matchesCategory = category == nil || recipe.category == category
                
                let matchesFavorites = !showFavoritesOnly  || recipe.isFavorite
                
                return matchesSearch && matchesCategory && matchesFavorites
            }
        } catch {
            errorMessage = "Failed to load local recipes: " + error.localizedDescription
            recipes = []
        }
        
        isLoading = false
    }
    
    func refreshRecipes(from modelContext: ModelContext, searchString: String = "", category: String? = nil, showFavoritesOnly: Bool = false) async {
        isLoading = true
        errorMessage = nil

        let service = PersistentService(modelContext: modelContext)

        do {
            try await service.fetchAndSaveRecipes(query: searchString)
        } catch {
            errorMessage = "Network error: Unable to sync with server. Showing offline data."
        }

        loadRecipes(from: modelContext, searchString: searchString, category: category, showFavoritesOnly: showFavoritesOnly)
    }
    
    func clearDatabase(modelContext: ModelContext) {
        do {
            try modelContext.delete(model: RecipeItem.self)
            try modelContext.save()
            recipes.removeAll()
            categories = []
            isDatabaseEmpty = true
        } catch {
            errorMessage = "Failed to clear database: " + error.localizedDescription
        }
    }
}
