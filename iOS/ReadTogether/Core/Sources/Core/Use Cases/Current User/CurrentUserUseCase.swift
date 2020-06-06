//
//  CurrentUserUseCase.swift
//  
//
//  Created by Daniel Carlos Souza Carvalho on 6/1/20.
//

import Domain
import Security
import Persistence

/// Access to functionalities related to the authenticated user.
public struct CurrentUserUseCase {
    let userRepository: UserRepositoryProtocol
    let encryptedStore: EncryptedStore

    /// Returns authenticated user if any.
    ///
    /// Returns nil if there's no authenticated user or auth token on local storage.
    /// - Warning: Returns PersistenceError if it fails to access local storage.
    /// - Parameter completion: The block to execute after accessing local storage.
    /// - Parameter result: either success or failure
    public func currentUser(completion: @escaping (_ result: Result<AuthenticatedUser?, PersistenceError>) -> Void) {
        userRepository.fetch { (result) in
            switch result {
            case .success(let user):
                guard let user = user else {
                    return completion(.success(nil))
                }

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
