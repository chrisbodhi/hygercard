//
//  BlygdService.swift
//  HygerCard
//
//  Created by Christopher Boette on 11/24/26.
//

import Foundation
import Blygd

struct BlygdService {
    let client: Client
    
    init(server: URL, token: String?) {
        client = Client(serverURL: server, token: token)
    }
    
    func instance() async throws -> Operations.GetInstance.Output.Ok.Body {
        try await client.getInstance().ok.body
    }
    
    func feed() async throws -> Operations.ReaderFeed.Output.Ok.Body {
        try await client.readerFeed().ok.body
    }
    
    func feed(subscriptionId: Int) async throws -> Operations.ReaderFeed.Output.Ok.Body {
        try await client.readerFeed(query: .init(subscription: subscriptionId)).ok.body
    }
    
    func subscriptions() async throws -> Operations.ListSubscriptions.Output.Ok.Body {
        try await client.listSubscriptions().ok.body
    }
    
    func me() async throws -> Operations.GetMe.Output.Ok.Body {
        try await client.getMe().ok.body
    }
}
