//
//  TitledHomeSection.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 6/7/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import SwiftUI

struct TitledHomeSection<Content: View>: View {
    let title: String
    let content: () -> Content

    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.title)
                .fontWeight(.bold)
                .padding(.bottom)
            Group {
                content()
            }
        }
        .padding(.bottom)
        .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity, alignment: .topLeading)

    }
}

struct TitledHomeSection_Previews: PreviewProvider {
    static var previews: some View {
        TitledHomeSection(title: "Current Reads") {
            VStack() {
                Text("hello")
            }
        }
        .previewLayout(.fixed(width: 414, height: 240))
    }
}
