//
//  BooksListHomeSection.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 6/7/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import SwiftUI

struct BooksListHomeSection: View {
    let title: String
    let books: [BookViewData]
    var body: some View {
        VStack {
            if !books.isEmpty {
                TitledHomeSection(title: title) {
                    ScrollView(.horizontal) {
                        HStack(spacing: 16) {
                            ForEach(self.books, id: \.title) { book in
                                HomeBookCard(cover: book.image, bookTitle: book.title)
                            }
                        }
                    }
                }
            } else {
                EmptyView()
            }
        }
    }
}

extension BooksListHomeSection {
    struct BookViewData {
        var title: String
        var image: Image
    }
}

struct BooksListHomeSection_Previews: PreviewProvider {
    
    static var previews: some View {
        BooksListHomeSection(title: "Suggestions", books: [
            BooksListHomeSection.BookViewData(title: "O Senhor dos Anéis: As duas torres", image: Image("cover1")),
            BooksListHomeSection.BookViewData(title: "O Hobbit", image: Image("cover2")),
            BooksListHomeSection.BookViewData(title: "Os testamentos", image: Image("cover3")),
        ])
        .previewLayout(.fixed(width: 414, height: 300))
        .padding(.leading, 32)
    }
}


