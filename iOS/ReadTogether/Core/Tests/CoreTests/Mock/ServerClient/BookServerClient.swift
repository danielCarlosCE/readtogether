//
//  BookServerClient.swift
//  
//
//  Created by Daniel Carlos Souza Carvalho on 6/5/20.
//

import ServerClient
import Domain

class MockBookServerClient: BookServerClientProtocol {
    func search(byTerm: String, token: AuthToken, completion: @escaping (Result<[Book], Error>) -> Void) {
    }
}
