//
//  CoreDataStackManager.swift
//  
//
//  Created by Daniel Carlos Souza Carvalho on 8/29/20.
//

import CoreData

class CoreDataStackManager {
    static let shared = CoreDataStackManager()
    private init() {}

    lazy var persistentContainer: NSPersistentContainer = {
        let url = Bundle.module.url(forResource: "Model", withExtension: ".momd")!
        let model = NSManagedObjectModel(contentsOf: url)!
        let container = NSPersistentContainer(name: "Model", managedObjectModel: model)
        container.loadPersistentStores { description, error in
            if let error = error {
                fatalError("Unable to load persistent stores: \(error)")
            }
        }
        return container
    }()
}
