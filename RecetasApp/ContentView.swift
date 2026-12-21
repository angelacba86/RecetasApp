//
//  ContentView.swift
//  RecetasApp
//
//  Created by Miguel Ramirez on 20/12/26.
//

import SwiftUI

@MainActor
struct ContentView: View {
    @State private var favorites = FavoritesViewModel()

    var body: some View {
        TabView {
            RecipesView()
                .tabItem {
                    Label("Recetas", systemImage: "fork.knife")
                }

            FavoritesView()
                .tabItem {
                    Label("Mis favoritas", systemImage: "heart")
                }
        }
        .environment(favorites)
        .onAppear {

            favorites.startListening()
        }
        .onDisappear {

            favorites.stopListening()
        }
    }
}

#Preview {
    ContentView()
}
