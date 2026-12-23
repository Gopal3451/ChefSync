//
//  RecipeDetailView.swift
//  ChefSync
//
//  Created by Gopal Kumar on 04/11/26.
//

import SwiftUI
import SwiftData

struct RecipeDetailView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Bindable var recipe: RecipeItem
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                AsyncImage(url: URL(string: recipe.thumbnail)) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    Color.gray.opacity(0.3)
                        .overlay(ProgressView())
                }
                .frame(height: 250)
                .clipped()
                
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text(recipe.name)
                            .font(.title.bold())
                        
                        Spacer()
                        
                        Button {
                            recipe.isFavorite.toggle()
                            try? modelContext.save()
                        } label: {
                            Image(systemName: recipe.isFavorite ? "heart.fill" : "heart")
                                .font(.title2)
                                .foregroundColor(.red)
                        }
                    }
                    
                    HStack(spacing: 12) {
                        Label(recipe.category, systemImage: "folder")
                        Label(recipe.area, systemImage: "globe")
                    }
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    
                    Divider()
                        .padding(.vertical, 4)
                    
                    Text("Instructions")
                        .font(.headline)
                    
                    Text(recipe.instructions)
                        .font(.body)
                        .foregroundColor(.primary)
                        .lineSpacing(6)
                }
                .padding(.horizontal)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}
