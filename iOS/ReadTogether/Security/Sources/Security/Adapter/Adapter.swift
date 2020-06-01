//
//  Adapter.swift
//  
//
//  Created by Daniel Carlos Souza Carvalho on 6/1/20.
//

public struct Adapter {
    public static var encrypedStore: EncryptedStore {
        return KeychainStore()
    }
}
