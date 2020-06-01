//
//  SearchBooksUseCase.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Domain
import Security
import ServerClient

public struct SearchBooksUseCase: AuthenticatedUseCase {

    private(set) var currentUser: AuthenticatedUser
    private(set) var encryptedStore: EncryptedStore
    private let bookServerClient: BookServerClientProtocol

    internal init(currentUser: AuthenticatedUser, encryptedStore: EncryptedStore, bookServerClient: BookServerClientProtocol) {
        self.currentUser = currentUser
        self.encryptedStore = encryptedStore
        self.bookServerClient = bookServerClient
    }

    func search(byTerm term: String, completion: @escaping (Result<[Book], Error>) -> Void) throws {
        let token = try authToken()

        bookServerClient.search(byTerm: term, token: token, completion: completion)
    }
}
