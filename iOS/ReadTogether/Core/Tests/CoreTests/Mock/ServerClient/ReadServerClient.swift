//
//  ReadServerClient.swift
//  
//
//  Created by Daniel Carlos Souza Carvalho on 6/5/20.
//

import ServerClient
import Domain

class MockReadServerClient: ReadServerClientProtocol {
    func listMyReads(token: AuthToken, completion: @escaping (Result<[Read], Error>) -> Void) {

    }
}
