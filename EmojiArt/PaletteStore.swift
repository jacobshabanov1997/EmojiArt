//
//  PaletteStore.swift
//  EmojiArt
//
//  Created by Jacob  on 19.02.2026.
//

import SwiftUI

@Observable
class PaletteStore {
    let name: String
    var palettes: [Palette] {
        didSet {
            if palettes.isEmpty, !oldValue.isEmpty {
                palettes = oldValue
            }
        }
    }
    
    private var _cursorIndex = 0
    
    var cursorIndex: Int {
        get { boundsCheckedPaletteIndex(_cursorIndex) }
        set { _cursorIndex = boundsCheckedPaletteIndex(newValue) }
    }
    
    private func boundsCheckedPaletteIndex(_ index: Int) -> Int {
        var index = index % palettes.count
        if index < 0 {
            index += palettes.count
        }
        return index
    }
    
    func insert(_ palette: Palette, at insertionIndex: Int? = nil) {
        let insertionIndex = boundsCheckedPaletteIndex(insertionIndex ?? cursorIndex)
        if let index = palettes.firstIndex(where: { $0.id == palette.id }) {
            palettes.move(fromOffsets: IndexSet([index]), toOffset: insertionIndex)
            palettes.replaceSubrange(insertionIndex...insertionIndex, with: [palette])
        } else {
            palettes.insert(palette, at: insertionIndex)
        }
    }
    
    func insert(name: String, emojis: String, at index: Int? = nil) {
        insert(Palette(name: name, emojis: emojis), at: index)
    }
    
    func append(_ palette: Palette) {
        if let index = palettes.firstIndex(where: { $0.id == palette.id }) {
            if palettes.count == 1 {
                palettes = [palette]
            } else {
                palettes.remove(at: index)
                palettes.append(palette)
            }
        } else {
            palettes.append(palette)
        }
    }
    
    func append(name: String, emojis: String) {
        append(Palette(name: name, emojis: emojis))
    }
    

    
    init(name: String) {
        self.name = name
        palettes = Palette.builtins
        if palettes.isEmpty {
            palettes = [Palette(name: "Warning", emojis: "⚠️")]
        }
    }
}


//    func move(_ emoji: Emoji, by offset: CGOffset) {
//        let existingPosition = emojiArt[emoji].position
//            emojiArt[emoji].position = Emoji.Position(
//                x: existingPosition.x + Int(offset.width),
//                y: existingPosition.y - Int(offset.height)
//        )
//    }
//
//    func move(emojiwithId id: Emoji.ID, by offset: CG0ffset) {
//    if let emoji = emojiArt[id] {
//    move (emoji, by: offset)
//    }
//    }
//    func resize(_ emoji: Emoji, by scale: CGFloat) {
//    emojiArt[emojil.size = Int(CGFloat(emojiArt[emojil.size) * scale)
//    }
//    func resize(emojiWithId id: Emoji.ID, by scale: CGFloat) {
//    if let emoji = emojiArt[id] {
//    resize(emoji, by: scale)
//    }
//    }
//    Я хочу, чтобы вы посмотрели и отметили одну вещь, как я реализовал это в модели EmojiArt, потому что я использую подписку subscript:
//    subscript(_ emoji: Emoji) -> Emoji {
//    get {
//    if let index = index (of: emoji.id) {
//    return emojis[index]
//    } else {
//    return emoji |/ should probably throw error
//    }
//    }
//    set {
//    if let index = index(of: emoji.id) {
//    emojis[index] = newValue
//    }
//    }
//    }
