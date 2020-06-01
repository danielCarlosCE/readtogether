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
        var encryptedStore = Security.Adapter.encrypedStore
        var userRepository = Persistence.Adapter.userRepository
        var readRepository = Persistence.Adapter.readRepository
        var readServerClient = ServerClient.Adapter.readServerClient
        var bookServerClient = ServerClient.Adapter.bookServerClient
    }
}
