//
//  MainTabView.swift
//  BookSearchApp
//
//  Created by Fawzia Jassim on 3/29/26.
//

import SwiftUI

struct MainTabView: View {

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
