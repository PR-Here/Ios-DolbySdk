//
//  ContentView.swift
//  Theoplayer
//
//  Created by Pankaj Rana on 18/11/25.
//

import SwiftUI

struct ContentView: View {
    // Sample HLS video source from THEOplayer CDN
    let videoSource = "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4"
    let mimeType = "video/mp4"
    
    var body: some View {
        VStack {
            THEOplayerView(source: videoSource, mimeType: mimeType)
                .frame(height: 300)
                .cornerRadius(8)
                .padding()
                
            
            Text("THEOplayer iOS SDK")
                .font(.title2)
                .padding()
        }
    }
}

#Preview {
    ContentView()
}
