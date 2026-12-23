//
//  ContentView.swift
//  ChefSync
//
//  Created by Gopal Kumar on 04/11/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = RecipeListViewModel()
    @State private var searchText = ""
    @State private var showFavoritesOnly = false
    @State private var selectedCategory: String? = nil
    @State private var showDeleteConfirmation = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                if let errorMessage = viewModel.errorMessage {
                    HStack {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(.yellow)
                        Text(errorMessage)
                            .font(.subheadline)
                            .foregroundColor(.primary)
                        Spacer()
                        Button("Dismiss") {
                            viewModel.errorMessage = nil
                        }
                        .font(.subheadline.bold())
                    }
                    .padding()
                    .background(.ultraThinMaterial)
                    .cornerRadius(8)
                    .padding(.horizontal)
                    .padding(.top, 8)
                }
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        Button("All") {
                            selectedCategory = nil
                            viewModel.loadRecipes(from: modelContext, searchString: searchText, category: selectedCategory, showFavoritesOnly: showFavoritesOnly)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(selectedCategory == nil ? .accentColor : .gray.opacity(0.2))
                        .foregroundColor(selectedCategory == nil ? .white : .primary)

                        ForEach(viewModel.categories, id: \.self) { category in
                            Button(category) {
                                selectedCategory = category
                                viewModel.loadRecipes(from: modelContext, searchString: searchText, category: selectedCategory, showFavoritesOnly: showFavoritesOnly
                                )
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(selectedCategory == category ? .accentColor : .gray.opacity(0.2))
                            .foregroundColor(selectedCategory == category ? .white : .primary)
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical, 4)
                
                Group {
                    if viewModel.isLoading && viewModel.recipes.isEmpty {
                        ProgressView("Fetching recipes from API...")
                            .font(.subheadline)
                    } else {
                        if viewModel.recipes.isEmpty {
                            if viewModel.isDatabaseEmpty {
                                ContentUnavailableView {
                                    Label("No Recipes Available", systemImage: "fork.knife")
                                } description: {
                                    Text("Fetch recipes to get started.")
                                } actions: {
                                    Button("Reload") {
                                        Task { await refresh() }
                                    }
                                }
                            } else if showFavoritesOnly {
                                ContentUnavailableView(
                                    "No Favorites Yet",
                                    systemImage: "heart.slash",
                                    description: Text("Tap the heart icon on any recipe to save it to your bookmarks.")
                                )
                            } else {
                                ContentUnavailableView(
                                    "No Results Found",
                                    systemImage: "magnifyingglass",
                                    description: Text("Check your spelling or try searching for a different keyword.")
                                )
                            }
                        } else {
                            List(viewModel.recipes) { recipe in
                                NavigationLink(destination: RecipeDetailView(recipe: recipe)) {
                                    
                                    HStack(spacing: 12) {
                                        AsyncImage(url: URL(string: recipe.thumbnail)) { image in
                                            image
                                                .resizable()
                                                .scaledToFill()
                                        } placeholder: {
                                            Color.gray.opacity(0.3)
                                        }
                                        .frame(width: 60, height: 60)
                                        .cornerRadius(8)
                                        .clipped()
                                        
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(recipe.name)
                                                .font(.headline)
                                            Text("\(recipe.category) • \(recipe.area)")
                                                .font(.subheadline)
                                                .foregroundColor(.secondary)
                                        }
                                    }
                                    
                                    
                                }
                                
                            }
                        }
                    }
                }
            }
            
            .navigationTitle("ChefSync Recipes")
            .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search by title or category")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack(spacing: 8) {
                        Button(role: .destructive) {
                            showDeleteConfirmation = true
                        } label: {
                            Image(systemName: "trash")
                                .foregroundColor(.red)
                                .frame(width: 32, height: 32)
                                .background(.ultraThinMaterial)
                                .clipShape(Circle())
                        }
                        .buttonStyle(.plain)
                        .confirmationDialog("Delete all recipes, including favorites?", isPresented: $showDeleteConfirmation, titleVisibility: .visible) {
                            Button("Delete All", role: .destructive) {
                                selectedCategory = nil
                                showFavoritesOnly = false
                                searchText = ""
                                viewModel.clearDatabase(modelContext: modelContext)
                            }
                        }

                        Button {
                            showFavoritesOnly.toggle()
                            viewModel.loadRecipes(from: modelContext, searchString: searchText, category: selectedCategory, showFavoritesOnly: showFavoritesOnly)
                        } label: {
                            Image(systemName: showFavoritesOnly ? "heart.fill" : "heart")
                                .foregroundColor(.red)
                                .frame(width: 32, height: 32)
                                .background(.ultraThinMaterial)
                                .clipShape(Circle())
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .onChange(of: searchText) { _, newValue in
                viewModel.loadRecipes(from: modelContext, searchString: newValue, category: selectedCategory, showFavoritesOnly: showFavoritesOnly)
            }
            .refreshable { await refresh() }
            .task { await refresh() }
        }
    }
    
    private func refresh() async {
        await viewModel.refreshRecipes(from: modelContext, searchString: searchText, category: selectedCategory, showFavoritesOnly: showFavoritesOnly)
    }
}

#Preview {
    ContentView()
        .modelContainer(for: RecipeItem.self, inMemory: true)
}

