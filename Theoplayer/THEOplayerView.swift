//
//  THEOplayerView.swift
//  Theoplayer
//
//  Created by Pankaj Rana on 18/11/25.
//

import SwiftUI
import THEOplayerSDK
import UIKit

struct THEOplayerView: UIViewRepresentable {
    let source: String
    let mimeType: String
    var license: String?
    
    func makeUIView(context: Context) -> UIView {
        let containerView = UIView()
        containerView.backgroundColor = .black
        
        // Configure player
        let configBuilder = THEOplayerConfigurationBuilder()
        if let license = license {
            configBuilder.license = license
        }
        let theoplayer = THEOplayer(configuration: configBuilder.build())
        
        // Set up player frame
        theoplayer.frame = containerView.bounds
        theoplayer.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        
        // Add player to container
        theoplayer.addAsSubview(of: containerView)
        
        // Set source
        let sourceDescription = SourceDescription(
            source: TypedSource(src: source, type: mimeType)
        )
        theoplayer.source = sourceDescription
        
        // Store player reference
        context.coordinator.player = theoplayer
        
        return containerView
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {
        // Update player if needed
        if let player = context.coordinator.player {
            let sourceDescription = SourceDescription(
                source: TypedSource(src: source, type: mimeType)
            )
            player.source = sourceDescription
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
    
    class Coordinator {
        var player: THEOplayer?
    }
}

