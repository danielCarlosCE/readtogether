//
//  Core.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

public class Core {
    public static let shared = Core()
    public let useCases: UseCases

    private let environment: Environment

    internal init(environment: Environment = Environment()) {
        self.environment = environment
        self.useCases = UseCases(environment: environment)
    }
}
