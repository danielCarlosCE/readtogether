//
//  UserRepository.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/31/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Foundation

struct UserRepository: UserRepositoryProtocol {
    func persist(authenticatedUser: AuthenticatedUser, completion: @escaping (Result<Void, PersistanceError>) -> Void) {}

    func fetch(completion: @escaping (Result<AuthenticatedUser, PersistanceError>) -> Void) {
        completion(.success(AuthenticatedUser()))
    }
}
