//
//  Core+Environment.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Persistence
import ServerClient
import Security

extension Core {
    struct Environment {
        var encryptedStore = Security.encrypedStore
        var userRepository = Persistence.userRepository
        var readRepository = Persistence.readRepository
        var readServerClient = ServerClient.readServerClient
        var bookServerClient = ServerClient.bookServerClient
    }
}
