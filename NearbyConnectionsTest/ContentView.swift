//
//  ContentView.swift
//  NearbyConnectionsTest
//
//  Created by Dawid Prajzner on 09/08/2025.
//

import SwiftUI

struct ContentView: View {
    func startAdvertising() {
        // ...
    }

    func stopAdvertising() {
        // ...
    }

    func startDiscovery() {
        // ...
    }

    func stopDiscovery() {
        // ...
    }

    var body: some View {
        VStack {
            Image(systemName: "wifi.circle")
                .resizable()
                .frame(width: 40, height: 40)
                .foregroundStyle(.tint)
            Text("Nearby Connections Test")
                .font(.title)
                .padding(.bottom, 40)
            VStack(spacing: 30) {
                VStack(spacing: 10) {
                    Text("Advertising")
                        .font(.headline)
                    Button(action: startAdvertising) {
                        Label("Start Advertising", systemImage: "antenna.radiowaves.left.and.right")
                    }
                    Button(action: stopAdvertising) {
                        Label("Stop Advertising", systemImage: "antenna.radiowaves.left.and.right.slash")
                    }
                }
                VStack(spacing: 10) {
                    Text("Discovery")
                        .font(.headline)
                    Button(action: startDiscovery) {
                        Label("Start Discovery", systemImage: "eye")
                    }
                    Button(action: stopDiscovery) {
                        Label("Stop Discovery", systemImage: "eye.slash")
                    }
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
