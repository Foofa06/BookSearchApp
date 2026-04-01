//
//  BookSearchAppApp.swift
//  BookSearchApp
//
//  Created by Fawzia Jassim on 3/28/26.
//

import SwiftUI
 
@main
struct BookSearchAppApp: App {
 
    let coreDataManager = CoreDataManager.shared
 
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, coreDataManager.context)
        }
    }
}
