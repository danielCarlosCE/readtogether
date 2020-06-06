//
//  Core.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

/// The entry point of the Read Together application.
///
/// Core is intended to be used as a Singleton in your application, so there's no public initializer. Use `shared` static property to access the shared instance.
public class Core {
    ///The singleton instance of Core
    public static let shared = Core()
    /// A collection of all functionality available on Core
    public let useCases: UseCases

    private let environment: Environment

    internal init(environment: Environment = Environment()) {
        self.environment = environment
        self.useCases = UseCases(environment: environment)
    }
}
