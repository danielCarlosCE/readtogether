//
//  CommentsHomeSection.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 6/7/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import SwiftUI

struct CommentsHomeSection: View {
    let comments: [CommentViewData]
    var body: some View {
        VStack {
            if !comments.isEmpty {
                TitledHomeSection(title: "Recent Comments") {
                    VStack {
                        ForEach(self.comments, id: \.text) { comment in
                            HomeCommentRow(author: comment.author, text: comment.text)
                        }
                    }
                }
                .clipped()
            } else {
                EmptyView()
            }
        }
    }
}

extension CommentsHomeSection {
    struct CommentViewData {
        var author: String
        var text: String
    }
}
struct CommentsHomeSection_Previews: PreviewProvider {
    static var previews: some View {
        CommentsHomeSection(comments: [
            CommentsHomeSection.CommentViewData(author: "Daniel",
                                                text: "An suas viderer pro. Vis cu magna altera, ex his vivendo atomorum."),
            CommentsHomeSection.CommentViewData(author: "Ronald Robertson",
                                                text: "An saa viderer pro. Vis cu magna altera, ex his vivendo atomorum."),
        ])
        .previewLayout(.fixed(width: 414, height: 300))
        .padding()
    }
}
