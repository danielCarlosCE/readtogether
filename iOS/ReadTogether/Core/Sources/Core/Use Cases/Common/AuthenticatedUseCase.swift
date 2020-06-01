//
//  AuthenticatedUseCase.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Domain
import Security
import ServerClient

protocol AuthenticatedUseCase {
    var currentUser: AuthenticatedUser { get }
    var encryptedStore: EncryptedStore { get }
    func authToken() throws -> AuthToken
}

extension AuthenticatedUseCase {
    func authToken() throws -> AuthToken {
        guard let token = encryptedStore.token(for: currentUser) else {
            throw AuthenticatedUseCaseError()
        }

        return AuthToken(token: token)
    }
}

struct AuthenticatedUseCaseError: Error {}
