//
//  UserRepository.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/31/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Domain

struct UserRepository: UserRepositoryProtocol {
    func persist(authenticatedUser: AuthenticatedUser, completion: @escaping (Result<Void, PersistenceError>) -> Void) {}

    func fetch(completion: @escaping (Result<AuthenticatedUser?, PersistenceError>) -> Void) {
        completion(.success(AuthenticatedUser()))
    }
}
