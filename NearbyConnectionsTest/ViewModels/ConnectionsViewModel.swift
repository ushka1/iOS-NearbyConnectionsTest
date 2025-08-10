//
//  ConnectionsViewModel.swift
//  NearbyConnectionsTest
//
//  Created by Dawid Prajzner on 10/08/2025.
//

import Foundation

class ConnectionsViewModel: ObservableObject {
    @Published var isAdvertising = false
    @Published var isDiscovering = false
    @Published var discoveredDevices: [String] = []
    
    private let connectionManagerWrapper: ConnectionManagerWrapper
    private let advertiserWrapper: AdvertiserWrapper
    private let discovererWrapper: DiscovererWrapper

    init() {
        let connectionManagerWrapper = ConnectionManagerWrapper()
        let advertiserWrapper = AdvertiserWrapper(connectionManager: connectionManagerWrapper.connectionManager)
        let discovererWrapper = DiscovererWrapper(connectionManager: connectionManagerWrapper.connectionManager)

        self.connectionManagerWrapper = connectionManagerWrapper
        self.advertiserWrapper = advertiserWrapper
        self.discovererWrapper = discovererWrapper
    }

    func startAdvertising() {
        isAdvertising = true
        print("Start Advertising called")
    }

    func stopAdvertising() {
        isAdvertising = false
        print("Stop Advertising called")
    }

    func startDiscovery() {
        isDiscovering = true
        print("Start Discovery called")
        // ...
    }

    func stopDiscovery() {
        isDiscovering = false
        print("Stop Discovery called")
        // ...
    }
}
