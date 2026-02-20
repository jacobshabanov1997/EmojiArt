//
//  EmojiArtApp.swift
//  EmojiArt
//
//  Created by Jacob  on 17.02.2026.
//

import SwiftUI

@main
struct EmojiArtApp: App {
    @State var defaultDocument = EmojiArtDocument()
    @State var paletteStore = PaletteStore(name: "Main")
    
    var body: some Scene {
        WindowGroup {
            EmojiArtDocumentView(document: defaultDocument)
                .environment(paletteStore)
        }
    }
}
