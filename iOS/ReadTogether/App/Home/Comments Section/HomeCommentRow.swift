//
//  HomeCommentRow.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 6/7/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import SwiftUI

struct HomeCommentRow: View {
    let author: String
    let text: String
    var body: some View {
        VStack(alignment: .leading) {
            Text(author)
                .font(.caption)
                .font(Font.system(size: 15))
                .lineLimit(1)
                .padding(.bottom, 4)
            
            Text(text)
                .fontWeight(.regular)
                .foregroundColor(Color.black.opacity(0.75))
                .lineLimit(2)
                .font(Font.system(size: 13))

            Divider()
                .offset(x: 24)
                .padding(.top, 16)
        }
        .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity, alignment: .topLeading)
    }
}


struct HomeCommentRow_Previews: PreviewProvider {
    static var previews: some View {
        HomeCommentRow(author: "Daniel", text: "An suas viderer pro. Vis cu magna altera, ex his vivendo atomorum.")
            .previewLayout(.fixed(width: 382, height: 80))
    }
}
