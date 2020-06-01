//
//  ContentView.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import SwiftUI
import Foundation
import Core
import Domain

extension Read: Identifiable {
    public var id: UUID {
        UUID()
    }
}
struct ContentView: View {

    enum LoadState {
        case loading
        case loaded(read: [Read])
        case failed(error: Error)
        var reads: [Read]? {
            if case .loaded(let reads) = self {
                return reads
            }
            return nil
        }
        var error: Error? {
            if case .failed(let error) = self {
                return error
            }
            return nil
        }
    }

    func isLoading(_ s: LoadState) -> Bool {
        if case .loading = s {
            return true
        }
        return false
    }

    func isLoaded(_ s: LoadState) -> Bool {
        if case .loaded = s {
            return true
        }
        return false
    }

    func isError(_ s: LoadState) -> Bool {
        if case .failed = s {
            return true
        }
        return false
    }

    @State var loadState: LoadState =
        .loading
//    .loaded(read: [Book(title: "Buch"), Book(title: "Harry Potter"), Book(title: "Game of Thrones"), Book(title: "Narnia")].map { Read(book: $0) })


    private func loadMyCurrentReads() {
        let useCase = Core.shared.useCases.currentUserUseCase()
        useCase.currentUser { (result) in
            guard let user = try? result.get() else { return }

            let useCase = Core.shared.useCases.listMyCurrentReadsUseCase(currentUser: user)

            try? useCase.fetchReads { (result) in
                switch result {
                case .success(let reads):
                    DispatchQueue.main.async {
                        self.loadState = .loaded(read: reads)
                    }
                case .failure(let error):
                    print(error)
                }
            }
        }
    }

    var body: some View {
        GeometryReader { geometry in
            NavigationView {
                VStack {
                    ScrollView(.horizontal) {


                        HStack(alignment: .center) {
                            if (self.isLoading(self.loadState)) {

                                Text("Loading...")

                                    .frame(width: geometry.size.width)


                            }

                            if (self.isError(self.loadState)) {
                                Text(self.loadState.error?.localizedDescription ?? "Error")
                            }

                            if (self.isLoaded(self.loadState)) {
                                ForEach(self.loadState.reads ?? []) { read in
                                    VStack {
                                        Rectangle()
                                            .fill(Color(.lightGray))
                                            .frame(width: 120, height: 160)
                                            .cornerRadius(8)


                                        Text(read.book.title)
                                            .multilineTextAlignment(.center)
                                            .font(Font.system(size: 14))
                                            .frame(width: 125, height: 50, alignment: .top)


                                    }.frame(width: 125, height: 220).padding()
                                }
                            }
                        }
                        .frame(height: 220)

                        .onAppear(perform: self.loadMyCurrentReads)
                        .navigationBarTitle(Text("My Reads"))
                    }
                    Button(action: {

                    }) {
                        Text("Create New Read")
                    }
                    .frame(width: geometry.size.width, height: 45)
                    .foregroundColor(Color.black)
                    .background(Color.gray)
                    Spacer()
                }.padding(.top)
            }
        }

    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
