//
//  ServerClient.swift
//  
//
//  Created by Daniel Carlos Souza Carvalho on 6/1/20.
//

public struct ServerClient {
    public static var bookServerClient: BookServerClientProtocol {
        return BookServerClient()
    }
    public static var readServerClient: ReadServerClientProtocol {
        return ReadServerClient()
    }
}
