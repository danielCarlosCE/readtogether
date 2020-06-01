//
//  ListMyCurrentReadsUseCase.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Domain
import Security
import Persistence
import ServerClient

public struct ListMyCurrentReadsUseCase: AuthenticatedUseCase {
    private(set) var currentUser: AuthenticatedUser
    private(set) var encryptedStore: EncryptedStore
    private let readRepository: ReadRespositoryProtocol
    private let readServerClient: ReadServerClientProtocol

    internal init(currentUser: AuthenticatedUser, encryptedStore: EncryptedStore, readRepository: ReadRespositoryProtocol, readServerClient: ReadServerClientProtocol) {
        self.currentUser = currentUser
        self.encryptedStore = encryptedStore
        self.readRepository = readRepository
        self.readServerClient = readServerClient
    }

    public func fetchReads(updateReads: @escaping (Result<[Read], Error>) -> Void) throws {
        let token = try authToken()

        fetchLocal { reads in
            self.updateFromServer(token: token, localReads: reads, updateReads: updateReads)
        }

    }

    private func fetchLocal(_ completion: @escaping ([Read]?) -> Void) {
        readRepository.listAll(for: currentUser) { result in
            guard let reads = try? result.get() else {
                return completion(nil)
            }
            completion(reads)
        }
    }

    private func updateFromServer(token: AuthToken, localReads: [Read]?, updateReads: @escaping (Result<[Read], Error>) -> Void) {
        readServerClient.listMyReads(token: token) { result in
            switch result {
            case .success(let reads):
                self.persist(reads, updateReads: updateReads)
            case .failure(let error):
                if let localReads = localReads {
                    updateReads(.success(localReads))
                }
                updateReads(.failure(error))
            }
        }
    }

    private func persist(_ reads: [Read], updateReads: @escaping (Result<[Read], Error>) -> Void) {
        readRepository.persist(reads: reads) { _ in
            updateReads(.success(reads))
        }
    }
}
