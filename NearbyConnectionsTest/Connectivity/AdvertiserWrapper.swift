//
//  AdvertiserWrapper.swift
//  NearbyConnectionsTest
//
//  Created by Dawid Prajzner on 10/08/2025.
//

import Foundation
import NearbyConnections

class AdvertiserWrapper {
    private let advertiser: Advertiser

    init(connectionManager: ConnectionManager) {
        advertiser = Advertiser(connectionManager: connectionManager)
        advertiser.delegate = self
    }

    func startAdvertising() {
        // The endpoint info can be used to provide arbitrary information to the
        // discovering device (e.g. device name or type).
        advertiser.startAdvertising(using: "Apple Advertiser".data(using: .utf8)!)
    }

    func stopAdvertising() {
        advertiser.stopAdvertising()
    }
}

extension AdvertiserWrapper: AdvertiserDelegate {
    func advertiser(
        _: Advertiser,
        didReceiveConnectionRequestFrom _: EndpointID,
        with _: Data,
        connectionRequestHandler: @escaping (Bool) -> Void
    ) {
        // Accept or reject any incoming connection requests. The connection will still need to
        // be verified in the connection manager delegate.
        connectionRequestHandler(true)
    }
}
