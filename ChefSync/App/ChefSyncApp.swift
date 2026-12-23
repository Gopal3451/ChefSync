//
//  ChefSyncApp.swift
//  ChefSync
//
//  Created by Gopal Kumar on 04/11/26.
//

import SwiftUI
import SwiftData

@main
struct ChefSyncApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: RecipeItem.self)
        }
    }
}
