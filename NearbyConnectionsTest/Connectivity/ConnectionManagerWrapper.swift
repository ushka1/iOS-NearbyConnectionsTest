//
//  ConnectionManagerWrapper.swift
//  NearbyConnectionsTest
//
//  Created by Dawid Prajzner on 10/08/2025.
//

import Foundation
import NearbyConnections

class ConnectionManagerWrapper {
    let serviceID = "com.dprajzner.NearbyConnectionsTest"
    let connectionManager: ConnectionManager

    init() {
        connectionManager = ConnectionManager(serviceID: serviceID, strategy: .cluster)
        connectionManager.delegate = self
        
        connectionManager.enableBLEV2()
    }
}

extension ConnectionManagerWrapper: ConnectionManagerDelegate {
    func connectionManager(
        _: ConnectionManager,
        didReceive _: String,
        from _: EndpointID,
        verificationHandler: @escaping (Bool) -> Void
    ) {
        // Optionally show the user the verification code. Your app should call this handler
        // with a value of `true` if the nearby endpoint should be trusted, or `false`
        // otherwise.
        verificationHandler(true)
    }

    func connectionManager(
        _: ConnectionManager,
        didReceive _: Data,
        withID _: PayloadID,
        from _: EndpointID
    ) {
        // A simple byte payload has been received. This will always include the full data.
    }

    func connectionManager(
        _: ConnectionManager,
        didReceive _: InputStream,
        withID _: PayloadID,
        from _: EndpointID,
        cancellationToken _: CancellationToken
    ) {
        // We have received a readable stream.
    }

    func connectionManager(
        _: ConnectionManager,
        didStartReceivingResourceWithID _: PayloadID,
        from _: EndpointID,
        at _: URL,
        withName _: String,
        cancellationToken _: CancellationToken
    ) {
        // We have started receiving a file. We will receive a separate transfer update
        // event when complete.
    }

    func connectionManager(
        _: ConnectionManager,
        didReceiveTransferUpdate _: TransferUpdate,
        from _: EndpointID,
        forPayload _: PayloadID
    ) {
        // A success, failure, cancelation or progress update.
    }

    func connectionManager(
        _: ConnectionManager,
        didChangeTo state: ConnectionState,
        for _: EndpointID
    ) {
        switch state {
        case .connecting:
            // A connection to the remote endpoint is currently being established.
            break
        case .connected:
            // We're connected! Can now start sending and receiving data.
            break
        case .disconnected:
            // We've been disconnected from this endpoint. No more data can be sent or received.
            break
        case .rejected:
            // The connection was rejected by one or both sides.
            break
        }
    }
}
