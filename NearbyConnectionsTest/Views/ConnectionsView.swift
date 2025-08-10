//
//  ContentView.swift
//  NearbyConnectionsTest
//
//  Created by Dawid Prajzner on 09/08/2025.
//

import SwiftUI

struct ConnectionsView: View {
    @StateObject private var viewModel = ConnectionsViewModel()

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
                    Button(action: viewModel.startAdvertising) {
                        Label("Start Advertising", systemImage: "antenna.radiowaves.left.and.right")
                    }
                    .disabled(viewModel.isAdvertising)
                    Button(action: viewModel.stopAdvertising) {
                        Label("Stop Advertising", systemImage: "antenna.radiowaves.left.and.right.slash")
                    }
                    .disabled(!viewModel.isAdvertising)
                }
                VStack(spacing: 10) {
                    Text("Discovery")
                        .font(.headline)
                    Button(action: viewModel.startDiscovery) {
                        Label("Start Discovery", systemImage: "eye")
                    }
                    .disabled(viewModel.isDiscovering)
                    Button(action: viewModel.stopDiscovery) {
                        Label("Stop Discovery", systemImage: "eye.slash")
                    }
                    .disabled(!viewModel.isDiscovering)
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    ConnectionsView()
}
