//
//  ListView.swift
//  HygerCard
//
//  Created by Christopher Boette on 11/24/26.
//

import SwiftUI
internal import System

struct ListView: View {
    let blyg: Blyg
    var body: some View {
        Text(blyg.title)
    }
}

#Preview {
    let b = Blyg(title: "abc", authors: [], location: URL(string: "")!)
    ListView(blyg: b)
}
