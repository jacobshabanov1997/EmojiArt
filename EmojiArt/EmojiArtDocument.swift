//
//  EmojiArtDocument.swift
//  EmojiArt
//
//  Created by Jacob  on 17.02.2026.
//

import SwiftUI
internal import Combine

@Observable
class EmojiArtDocument {
    typealias Emoji = EmojiArt.Emoji
    
    private var emojiArt = EmojiArt()
    
    init() {
        emojiArt.addEmoji("🚲", at: .init(x: -200, y: -150), size: 200)
        emojiArt.addEmoji("🔥", at: .init(x: 250, y: 100), size: 80)
    }
    
    var emojis: [Emoji] {
        emojiArt.emojis
    }
    
    var background: URL? {
        emojiArt.background
    }
    
    // MARK: - Intents
    
    func setBackGround(_ url: URL?) {
        emojiArt.background = url
    }
    
    func addEmoji(_ emoji: String, at position: Emoji.Position, size: CGFloat) {
        emojiArt.addEmoji(emoji, at: position, size: Int(size))
    }
    
    func move(_ emoji: Emoji, by offset: CGOffset) {
        let existingPosition = emojiArt[emoji].position
        emojiArt[emoji].position = Emoji.Position(
            x: existingPosition.x + Int(offset.width),
            y: existingPosition.y - Int(offset.height)
        )
    }
    
    func move(emojiWithId id: Emoji.ID, by offset: CGOffset) {
        if let emoji = emojiArt[id] {
            move(emoji, by: offset)
        }
    }
    
    func resize(_ emoji: Emoji, by scale: CGFloat) {
        emojiArt[emoji].size = Int(CGFloat(emojiArt[emoji].size) * scale)
    }
    
    func resize(emojiWidthId id: Emoji.ID, by scale: CGFloat) {
        if let emoji = emojiArt[id] {
            resize(emoji, by: scale)
        }
    }
    
    func delete(_ emoji: Emoji) {
        emojiArt.removeEmoji(emoji)
    }
    
    func delete(emojiWidth id: Emoji.ID) {
        if let emoji = emojiArt[id] {
            delete(emoji)
        }
    }

}

//extension EmojiArt.Emoji {
//    var font: Font {
//        Font.system(size: CGFloat(size))
//    }
//}
