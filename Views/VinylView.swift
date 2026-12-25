//
//  VinylView.swift
//  Isle_Project
//
//  Created by Gian Lardizabal on 12/24/26.
//

import SwiftUI

struct VinylView: View {
    let image: NSImage?
    let isPlaying: Bool
    private let degreesPerSecond: Double = 60
    @State private var turned: Double = 0
    @State private var playStarted = Date()
    
    

    var body: some View {
        TimelineView(.animation(paused: !isPlaying)) { context in
                let playing = isPlaying
                    ? context.date.timeIntervalSince(playStarted) * degreesPerSecond
                    : 0
                record
                    .rotationEffect(.degrees(turned + playing))
            }
            .onChange(of: isPlaying) { _, nowPlaying in
                if nowPlaying {
                    playStarted = .now
                } else {
                    turned += Date.now.timeIntervalSince(playStarted) * degreesPerSecond
                }
            }
        }



    private var record: some View {
        GeometryReader { geo in
            let size = min(geo.size.width, geo.size.height)

            ZStack {
                ArtworkView(image: image, cornerRadius: 0)

                ForEach([0.14, 0.24, 0.34], id: \.self) { inset in
                    Circle()
                        .stroke(.black.opacity(0.22), lineWidth: max(0.5, size * 0.012))
                        .padding(size * inset)
                }

                Circle()
                    .fill(.black)
                    .frame(width: size / 6, height: size / 6)
            }
            .frame(width: size, height: size)
            .clipShape(Circle())
        }
        .aspectRatio(1, contentMode: .fit)
    }
}

