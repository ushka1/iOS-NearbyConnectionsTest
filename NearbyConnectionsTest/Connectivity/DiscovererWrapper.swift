//
//  DiscovererWrapper.swift
//  NearbyConnectionsTest
//
//  Created by Dawid Prajzner on 10/08/2025.
//

import Foundation
import NearbyConnections

class DiscovererWrapper {
    let discoverer: Discoverer

    init(connectionManager: ConnectionManager) {
        discoverer = Discoverer(connectionManager: connectionManager)
        discoverer.delegate = self

        discoverer.startDiscovery()
    }
}

extension DiscovererWrapper: DiscovererDelegate {
    func discoverer(
        _ discoverer: Discoverer,
        didFind endpointID: EndpointID,
        with context: Data
    ) {
        // An endpoint was found.
    }

    func discoverer(_ discoverer: Discoverer, didLose endpointID: EndpointID) {
        // A previously discovered endpoint has gone away.
    }
}
