//
//  Core.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Foundation

class Core {
    static let shared = Core()

    lazy private(set) var useCases = { UseCases(environment: environment) }()

    private let environment = Environment()

    private init() { }

    func currentUser(completion: @escaping (Result<AuthenticatedUser?, PersistanceError>) -> Void) {
        environment.userRepository.fetch { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let user):
                guard self.environment.encryptedStore.token(for: user) != nil else {
                    return completion(.success(nil))
                }

                return completion(.success(user))

            case .failure(let error):
                completion(.failure(error))
            }
        }
    }

}

