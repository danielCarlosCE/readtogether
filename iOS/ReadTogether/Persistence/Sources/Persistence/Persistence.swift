//
//  Persistence.swift
//  
//
//  Created by Daniel Carlos Souza Carvalho on 6/1/20.
//

public struct Persistence {
    public static var userRepository: UserRepositoryProtocol {
        return UserRepository()
    }

    public static var readRepository: ReadRespositoryProtocol {
        return ReadRepository()
    }
}
