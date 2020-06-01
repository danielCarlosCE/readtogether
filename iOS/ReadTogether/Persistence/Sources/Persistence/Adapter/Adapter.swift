//
//  Adapter.swift
//  
//
//  Created by Daniel Carlos Souza Carvalho on 6/1/20.
//

public struct Adapter {
    public static var userRepository: UserRepositoryProtocol {
        return UserRepository()
    }

    public static var readRepository: ReadRespositoryProtocol {
        return ReadRepository()
    }
}
