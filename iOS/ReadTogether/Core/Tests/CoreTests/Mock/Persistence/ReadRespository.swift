//
//  ReadRespository.swift
//  
//
//  Created by Daniel Carlos Souza Carvalho on 6/5/20.
//

import Persistence
import Domain

class MockReadRespository: ReadRespositoryProtocol {
    func persist(reads: [Read], completion: @escaping (Result<Void, PersistenceError>) -> Void) {

    }

    func listAll(for: AuthenticatedUser, completion: @escaping (Result<[Read], PersistenceError>) -> Void) {

    }
}
