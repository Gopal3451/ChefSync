//
//  RecipeItem.swift
//  ChefSync
//
//  Created by Gopal Kumar on 04/11/26.
//

import Foundation
import SwiftData

@Model
class RecipeItem {
    @Attribute(.unique) var id: String
    var name: String
    var category: String
    var area: String
    var instructions: String
    var thumbnail: String
    var isFavorite: Bool
    
    
    init(id: String, name: String, category: String, area: String, instructions: String, thumbnail: String, isFavorite: Bool = false) {
        self.id = id
        self.name = name
        self.category = category
        self.area = area
        self.instructions = instructions
        self.thumbnail = thumbnail
        self.isFavorite = isFavorite
    }
}
