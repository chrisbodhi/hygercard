//
//  ContentView.swift
//  HygerCard
//
//  Created by Christopher Boette on 11/21/26.
//

import SwiftUI
import SwiftData
import Blygd
internal import System
internal import OpenAPIRuntime

let b = Blyg(title: "My blyg", authors: ["auter"], location: URL(filePath: "http://intertwingle.tm")!)
let post = Post(parent: b, kind: Kind(rawValue: "thread")!, author: ["auter"], body: "lorem ipsum", hasQuote: true)

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    private var posts: [Post] = [post]
    @State private var blygs: [Blyg] = [b]
    @State private var subscriptions: [Blyg] = []
    @State private var selected: Blyg?

    var body: some View {
        NavigationSplitView {
            List(selection: $selected) {
                ForEach(subscriptions) { blyg in
                    NavigationLink(value: blyg) {
                        SubscriptionRow(blyg: blyg)
                    }
                }
            }
            .navigationSplitViewColumnWidth(min: 180, ideal: 200)
            .toolbar {
                ToolbarItem {
                    Button(action: addItem) {
                        Label("Add Item", systemImage: "plus")
                    }
                }
            }
        } detail: {
            if let selected {
                PostsList(blyg: selected)
            } else {
                Text("Select a subscription")
                    .foregroundStyle(.secondary)
            }
        }
        .task {
            let server = URL(string: "http://127.0.0.1:8080")!
            do {
                // client.readerFeed().ok.body.json
                // reader:read, expires 90d
                switch try await BlygdService(server: server, token: "").subscriptions() {
                case .json(let subs):
                    subscriptions = (subs.subscriptions?.map { s in
                        let authorName = (s.author?.value["name"] as? String) ?? ""
                        return Blyg(title: s.title ?? s.origin, authors: [authorName], location: URL(string: s.origin)!)
                    })!
                }
            } catch {
                print("blygd error!!", error)
            }
            
        }
    }

    private func addItem() {
        withAnimation {
            let newItem = Item(timestamp: Date())
            modelContext.insert(newItem)
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(items[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
