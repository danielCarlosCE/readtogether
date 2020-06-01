//
//  ReadRespository.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Domain

public protocol ReadRespositoryProtocol {
    func persist(reads: [Read], completion: @escaping (Result<Void, PersistanceError>) -> Void)
    func listAll(for: AuthenticatedUser, completion: @escaping (Result<[Read], PersistanceError>) -> Void)
}
