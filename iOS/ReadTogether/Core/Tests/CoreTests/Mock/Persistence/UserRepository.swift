//
//  UserRepository.swift
//  
//
//  Created by Daniel Carlos Souza Carvalho on 6/5/20.
//

import Persistence
import Domain

class MockUserRepository: UserRepositoryProtocol {
    var fetchResult: Result<AuthenticatedUser?, PersistenceError>?
    var persistResult: Result<Void, PersistenceError>?

    func persist(authenticatedUser: AuthenticatedUser, completion: @escaping (Result<Void, PersistenceError>) -> Void) {
        guard let result = persistResult else { return }
        completion(result)
    }

    func fetch(completion: @escaping (Result<AuthenticatedUser?, PersistenceError>) -> Void) {
        guard let result = fetchResult else { return }
        completion(result)
    }

}
