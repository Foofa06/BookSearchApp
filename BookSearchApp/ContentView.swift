//
//  ContentView.swift
//  BookSearchApp
//
//  Created by Fawzia Jassim on 3/30/26.
//

import SwiftUI

struct ContentView: View {

    @StateObject var favoritesVM = FavoritesViewModel()

    var body: some View {

        TabView {

            SearchView(favoritesVM: favoritesVM)
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }

            FavoritesView(viewModel: favoritesVM)
                .tabItem {
                    Label("Favorites", systemImage: "star.fill")
                }

        }
    }
}
