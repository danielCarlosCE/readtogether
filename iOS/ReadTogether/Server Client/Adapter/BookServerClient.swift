//
//  BookServerClient.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/31/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Foundation

struct BookServerClient: BookServerClientProtocol {
    func search(byTerm: String, token: AuthToken, completion: @escaping (Result<[Book], Error>) -> Void) {

    }
}
