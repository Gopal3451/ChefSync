//
//  RecipeResponse.swift
//  ChefSync
//
//  Created by Gopal Kumar on 04/11/26.
//

import Foundation

struct RecipeAPIResponse: Codable, Identifiable {
    let id: String
    let name: String
    let category: String?
    let area: String?
    let instructions: String?
    let thumbnail: String?
    
    enum CodingKeys: String, CodingKey {
        case id = "idMeal"
        case name = "strMeal"
        case category = "strCategory"
        case area = "strArea"
        case instructions = "strInstructions"
        case thumbnail = "strMealThumb"
    }
}

struct RecipeResponse: Codable {
    let meals: [RecipeAPIResponse]?
}
