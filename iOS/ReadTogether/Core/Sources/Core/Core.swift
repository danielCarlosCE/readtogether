//
//  Core.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

public class Core {
    public static let shared = Core()

    lazy public var useCases = { UseCases(environment: environment) }()

    private let environment = Environment()

    private init() { }

}
