//
//  EncryptedStore.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Domain

public protocol EncryptedStore {
    func token(for: AuthenticatedUser) -> String?
    func saveToken(for: AuthenticatedUser) throws
}
