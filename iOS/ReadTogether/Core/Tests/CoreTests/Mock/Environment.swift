//
//  Environment.swift
//  
//
//  Created by Daniel Carlos Souza Carvalho on 6/5/20.
//
@testable import Core
import Persistence

extension Core.Environment {
    static var mock: Core.Environment {
        Core.Environment(
            encryptedStore: MockEncryptedStore(),
            userRepository: MockUserRepository(),
            readRepository: MockReadRespository(),
            readServerClient: MockReadServerClient(),
            bookServerClient: MockBookServerClient())
    }
}
