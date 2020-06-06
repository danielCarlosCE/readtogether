//
//  Core+UseCases.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Domain

extension Core {
    public struct UseCases {
        let environment: Environment

        public func currentUserUseCase() -> CurrentUserUseCase {
            CurrentUserUseCase(userRepository: environment.userRepository,
                               encryptedStore: environment.encryptedStore)
        }

        public func listMyCurrentReadsUseCase(currentUser: AuthenticatedUser) -> ListMyCurrentReadsUseCase {
            ListMyCurrentReadsUseCase(currentUser: currentUser,
                                      encryptedStore: environment.encryptedStore,
                                      readRepository: environment.readRepository,
                                      readServerClient: environment.readServerClient)
        }

        public func searchBooksUseCase(currentUser: AuthenticatedUser) -> SearchBooksUseCase {
            SearchBooksUseCase(currentUser: currentUser,
                               encryptedStore: environment.encryptedStore,
                               bookServerClient: environment.bookServerClient)
        }
    }
}
