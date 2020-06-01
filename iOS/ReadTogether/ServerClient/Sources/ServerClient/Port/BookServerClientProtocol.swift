//
//  BookServerClientProtocol.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Domain

public protocol BookServerClientProtocol {
    func search(byTerm: String, token: AuthToken, completion: @escaping (Result<[Book], Error>) -> Void)
}
