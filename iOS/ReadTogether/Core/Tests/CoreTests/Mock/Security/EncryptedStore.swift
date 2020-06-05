//
//  EncryptedStore.swift
//  
//
//  Created by Daniel Carlos Souza Carvalho on 6/5/20.
//

import Security
import Domain

class MockEncryptedStore: EncryptedStore {
    var token: String?
    func token(for: AuthenticatedUser) -> String? {
        return token
    }

    func saveToken(for: AuthenticatedUser) throws { }
}
