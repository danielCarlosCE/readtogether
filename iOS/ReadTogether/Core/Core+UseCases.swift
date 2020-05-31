//
//  Core+UseCases.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import Foundation

extension Core {
    struct UseCases {
        let environment: Environment

        func listMyCurrentReadsUseCase(currentUser: AuthenticatedUser) -> ListMyCurrentReadsUseCase {
            ListMyCurrentReadsUseCase(currentUser: currentUser,
                                      encryptedStore: environment.encryptedStore,
                                      readRepository: environment.readRepository,
                                      readServerClient: environment.readServerClient)
        }

        func searchBooksUseCase(currentUser: AuthenticatedUser) -> SearchBooksUseCase {
            SearchBooksUseCase(currentUser: currentUser,
                               encryptedStore: environment.encryptedStore,
                               bookServerClient: environment.bookServerClient)
        }
    }
}
