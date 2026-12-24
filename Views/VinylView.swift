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

    var body: some View {
        record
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

