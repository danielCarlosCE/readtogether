//
//  KeychainStore.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/31/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Foundation

struct KeychainStore: EncryptedStore {
    func token(for: AuthenticatedUser) -> String? {
        return "ta-na-mão"
    }

    func saveToken(for: AuthenticatedUser) throws { }
}
