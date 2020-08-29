//
//  ReadRepository.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/31/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Foundation
import Domain

struct ReadRepository: ReadRespositoryProtocol {
    func persist(reads: [Read], completion: @escaping (Result<Void, PersistenceError>) -> Void) {
        completion(.success(()))
    }

    func listAll(for: AuthenticatedUser, completion: @escaping (Result<[Read], PersistenceError>) -> Void) {
        DispatchQueue(label: "a").asyncAfter(deadline: .now() + 0.5) {
            completion(.success([Domain.Book(title: "Harry Potter"), Domain.Book(title: "Game of Thrones"), Domain.Book(title: "Narnia")].map { Read(book: $0) }))
        }
    }
}
