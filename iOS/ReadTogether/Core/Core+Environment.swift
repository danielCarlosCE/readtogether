//
//  Core+Environment.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Foundation

extension Core {
    struct Environment {
        //MARK: Security
        var encryptedStore: EncryptedStore = KeychainStore()
        //MARK: Persistance
        var userRepository: UserRepositoryProtocol = UserRepository()
        var readRepository: ReadRespositoryProtocol = ReadRepository()
        //MARK: Server Client
        var readServerClient: ReadServerClientProtocol = ReadServerClient()
        var bookServerClient: BookServerClientProtocol = BookServerClient()
    }
}
