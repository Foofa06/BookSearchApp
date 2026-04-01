//
//  CoreDataManager.swift
//  BookSearchApp
//
//  Created by Fawzia Jassim on 3/29/26.
//

import Foundation
import CoreData

class CoreDataManager {

    static let shared = CoreDataManager()

    let container = NSPersistentContainer(name: "BookModel")

    init() {
        container.loadPersistentStores { _, error in
            if let error = error {
                print("Core Data error:", error)
            }
        }
    }

    var context: NSManagedObjectContext {
        container.viewContext
    }

    func save() {
        try? context.save()
    }
}
