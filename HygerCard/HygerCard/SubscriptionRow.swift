//
//  SubscriptionRow.swift
//  HygerCard
//
//  Created by Christopher Boette on 11/28/26.
//

import SwiftUI

struct SubscriptionRow: View {
    let blyg: Blyg

    var body: some View {
        Text(blyg.title)
    }
}

#Preview {
    let b = Blyg(title: "abc", authors: [], location: URL(string: "")!)
    SubscriptionRow(blyg: b)
}
