//
//  PostsList.swift
//  HygerCard
//
//  Created by Christopher Boette on 11/28/26.
//

import SwiftUI

struct PostsList: View {
    let blyg: Blyg

    var body: some View {
        Text(blyg.title)
    }
}

#Preview {
    let b = Blyg(title: "abc", authors: [], location: URL(string: "")!)
    PostsList(blyg: b)
}
