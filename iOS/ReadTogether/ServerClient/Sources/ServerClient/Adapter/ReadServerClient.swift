//
//  ReadServerClient.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/31/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Foundation
import Domain

struct ReadServerClient: ReadServerClientProtocol {
    func listMyReads(token: AuthToken, completion: @escaping (Result<[Read], Error>) -> Void) {
        DispatchQueue(label: "a").asyncAfter(deadline: .now() + 1) {
            completion(.success([Book(title: "Buch"), Book(title: "Harry Potter"), Book(title: "Game of Thrones"), Book(title: "Narnia")].map { Read(book: $0) }))
//            completion(.failure(NSError(domain: "123", code: 123, userInfo: nil)))
        }
    }
}
