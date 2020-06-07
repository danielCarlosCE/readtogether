//
//  HomeBookCard.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 6/7/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import SwiftUI

struct HomeBookCard: View {
    let cover: Image
    let bookTitle: String
    
    var body: some View {
        VStack(alignment: .leading) {
            cover
                .resizable()
                .frame(width: 120, height: 170)
                .shadow(color: Color.black.opacity(0.25), radius: 4, x: 4, y: 4)
            Text(bookTitle)
                .font(.subheadline)
                .fontWeight(.bold)
                .lineLimit(1)
        }.frame(width: 120)
    }
}

struct HomeBookCard_Previews: PreviewProvider {
    static var previews: some View {
        HomeBookCard(cover: Image("cover1"), bookTitle: "O Senhor dos Anéis: A Sociedade do Anel")
    }
}
