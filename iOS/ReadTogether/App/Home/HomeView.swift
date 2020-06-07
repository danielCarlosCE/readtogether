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

struct HomeView: View {
    let currentReads: [BooksListHomeSection.BookViewData]
    let suggestions: [BooksListHomeSection.BookViewData]
    let recentComments: [CommentsHomeSection.CommentViewData]

    internal init(currentRead: [BooksListHomeSection.BookViewData] = [],
                  recentComments: [CommentsHomeSection.CommentViewData] = [],
                  suggestions: [BooksListHomeSection.BookViewData] = []) {
        self.currentReads = currentRead
        self.recentComments = recentComments
        self.suggestions = suggestions
        UITableView.appearance().separatorStyle = .none
    }


    var body: some View {
        NavigationView {
            List {
                //ForEach to make .listRowInsets work
                ForEach([0, 1, 2], id: \.self) {
                    self.row(forSection: $0)
                }
            }
            .padding([.leading])
            .navigationBarTitle("Read Together")
            .navigationBarItems(trailing: Image(systemName: "plus").foregroundColor(Color.blue))
        }.navigationViewStyle(StackNavigationViewStyle())
    }

    private func row(forSection section: Int) -> some View {
        Group {
            if (section == 0 && !self.currentReads.isEmpty) {
                BooksListHomeSection(title: "Current Reads", books: self.currentReads)
            }
            if (section == 1 && !self.recentComments.isEmpty) {
                CommentsHomeSection(comments: self.recentComments)

            }
            if (section == 2 && !self.suggestions.isEmpty) {
                BooksListHomeSection(title: "Suggestions", books: self.suggestions)
            }
        }.listRowInsets(EdgeInsets())
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        ForEach(["iPhone XS Max", "iPhone SE (2nd generation)", "iPad Pro (9.7-inch)", ], id: \.self) { deviceName in
            HomeView(

                currentRead: [
                    BooksListHomeSection.BookViewData(title: "O Senhor dos Anéis: As duas torres", image: Image("cover1")),
                    BooksListHomeSection.BookViewData(title: "O Hobbit", image: Image("cover2")),
                    BooksListHomeSection.BookViewData(title: "Os testamentos", image: Image("cover3")),
                ],

                recentComments: [
                    CommentsHomeSection.CommentViewData(author: "Daniel Souza",
                                                        text: "An suas viderer pro. Vis cu magna altera, ex his vivendo atomorum."),
                    CommentsHomeSection.CommentViewData(author: "Ronald Robertson",
                                                        text: "Vis cu magna altera. An saa viderer pro. Ex his vivendo atomorum."),
                ],

                suggestions: [
                    BooksListHomeSection.BookViewData(title: "Minha história", image: Image("cover4")),
                    BooksListHomeSection.BookViewData(title: "Harry Potter e a Pedra Filosofal", image: Image("cover5")),
                    BooksListHomeSection.BookViewData(title: "Extraordinário", image: Image("cover6"))
                ]

            )
            .previewDevice(PreviewDevice(rawValue: deviceName))
            .previewDisplayName(deviceName)
        }
    }
}
