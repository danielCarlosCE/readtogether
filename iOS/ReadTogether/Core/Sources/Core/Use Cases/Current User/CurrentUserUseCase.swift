//
//  CurrentUserUseCase.swift
//  
//
//  Created by Daniel Carlos Souza Carvalho on 6/1/20.
//

import Domain
import Security
import Persistence

public struct CurrentUserUseCase {
    let userRepository: UserRepositoryProtocol
    let encryptedStore: EncryptedStore

    public func currentUser(completion: @escaping (Result<AuthenticatedUser?, PersistanceError>) -> Void) {
        userRepository.fetch { (result) in
            switch result {
            case .success(let user):
                guard self.encryptedStore.token(for: user) != nil else {
                    return completion(.success(nil))
                }

                return completion(.success(user))

            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
