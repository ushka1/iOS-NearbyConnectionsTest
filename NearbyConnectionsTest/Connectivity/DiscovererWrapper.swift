//
//  DiscovererWrapper.swift
//  NearbyConnectionsTest
//
//  Created by Dawid Prajzner on 10/08/2025.
//

import Foundation
import NearbyConnections

class DiscovererWrapper {
    private let discoverer: Discoverer

    init(connectionManager: ConnectionManager) {
        discoverer = Discoverer(connectionManager: connectionManager)
        discoverer.delegate = self
    }
    
    func startDiscovery() {
        discoverer.startDiscovery()
    }
    
    func stopDiscovery() {
        discoverer.stopDiscovery()
    }
}

extension DiscovererWrapper: DiscovererDelegate {
    func discoverer(
        _ discoverer: Discoverer,
        didFind endpointID: EndpointID,
        with context: Data
    ) {
        print("Discovered \(endpointID)")
        
        // An endpoint was found. We request a connection to it. The endpoint info can be used
        // to provide arbitrary information to the discovering device (e.g. device name or type).
        discoverer.requestConnection(to: endpointID, using: "Apple Discoverer".data(using: .utf8)!)
    }

    func discoverer(_ discoverer: Discoverer, didLose endpointID: EndpointID) {
        // A previously discovered endpoint has gone away.
    }
}
