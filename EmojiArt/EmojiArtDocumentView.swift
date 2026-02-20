//
//  EmojiArtDocumentView.swift
//  EmojiArt
//
//  Created by Jacob  on 17.02.2026.
//

import SwiftUI

struct EmojiArtDocumentView: View {
    typealias Emoji = EmojiArt.Emoji
    
    
    @State var document: EmojiArtDocument
    @State private var zoom: CGFloat = 1
    @State private var pan: CGOffset = .zero
    @State private var selectedEmojis: Set<Emoji.ID> = []
    
    @GestureState private var gestureZoom: CGFloat = 1
    @GestureState private var gesturePan: CGOffset = .zero
    @GestureState private var gestureEmojiOffset: CGOffset = .zero
    @GestureState private var gestureEmojiScale: CGFloat = 1
    
    private var zoomGesture: some Gesture {
        MagnificationGesture()
            .updating($gestureZoom) { inMotionPinchScale, gestureZoom, _ in
                if selectedEmojis.isEmpty {
                    gestureZoom = inMotionPinchScale
                }
            }
            .updating($gestureEmojiScale) { inMotionPinchScale, gestureEmojiScale, _ in
                if !selectedEmojis.isEmpty {
                    gestureEmojiScale = inMotionPinchScale
                }
            }
            .onEnded { endingScale in
                if selectedEmojis.isEmpty {
                    zoom *= endingScale
                } else {
                    for id in selectedEmojis {
                        document.resize(emojiWidthId: id, by: endingScale)
                    }
                }
            }
    }
    
    private var panGesture: some Gesture {
        DragGesture()
            .updating($gesturePan) { value, gesturePan, _ in
                gesturePan = value.translation
            }
            .onEnded { value in
                pan += value.translation
            }
    }
    
    private let emojis = "👻🍎😃🤪☹️🤯🐶🐭🦁🐵🦆🐝🐢🐄🐖🌲🌴🌵🍄🌞🌎🔥🌈🌧️🌨️☁️⛄️⛳️🚗🚙🚓🚲🛺🏍️🚘✈️🛩️🚀🚁🏰🏠❤️💤⛵️"
    
    private let paletteEmojiSize: CGFloat = 40
    
    var body: some View {
        VStack(spacing: 0) {
            documentBody
            PaletteChooser()
                .font(.system(size: paletteEmojiSize))
                .padding(.horizontal)
                .scrollIndicators(.hidden)
        }
    }
    
    private var emojiDragGesture: some Gesture {
        DragGesture()
            .updating($gestureEmojiOffset) { value, gestureEmojiOffset, _ in
                gestureEmojiOffset = value.translation
            }
            .onEnded { value in
                for id in selectedEmojis {
                    document.move(emojiWithId: id, by: value.translation)
                }
            }
    }
    
    private var documentBody: some View {
        GeometryReader { geometry in
            ZStack {
                Color.white
                documentContents(in: geometry)
                    .scaleEffect(zoom * gestureZoom)
                    .offset(pan + gesturePan)
            }
            .gesture(panGesture.simultaneously(with: zoomGesture))
            .dropDestination(for: Sturldata.self) { sturldates, location in
                return drop(sturldates, at: location, in: geometry)
            }
        }
        .gesture(zoomGesture)
        .gesture(selectedEmojis.isEmpty ? panGesture : nil)
    }
    
    @ViewBuilder
    private func documentContents(in geometry: GeometryProxy) -> some View {
        AsyncImage(url: document.background)
            .position(Emoji.Position.zero.in(geometry))
            .onTapGesture {
                selectedEmojis.removeAll()
            }
        ForEach(document.emojis) { emoji in
            Text(emoji.string)
                .font(emoji.font)
                .border(selectedEmojis.contains(emoji.id) ? .blue : .clear)
                .scaleEffect(selectedEmojis.contains(emoji.id) ? gestureEmojiScale : 1)
                .offset(selectedEmojis.contains(emoji.id) ? gestureEmojiOffset : .zero)
                .position(emoji.position.in(geometry))
                .onTapGesture {
                    selectedEmojis.toggleMembership(of: emoji.id)
                }
                .gesture(selectedEmojis.contains(emoji.id) ? emojiDragGesture : nil)
        }
    }
    
    private func drop(_ sturldates: [Sturldata], at location: CGPoint, in geometry: GeometryProxy) -> Bool {
        for sturldata in sturldates {
            switch sturldata {
            case .url(let url):
                document.setBackGround(url)
                return true
            case .string(let emoji):
                document.addEmoji(
                    emoji,
                    at: emojiPosition(at: location, in: geometry),
                    size: paletteEmojiSize / zoom
                )
                return true
            default:
                break
            }
        }
        return false
    }
    
    
    private func emojiPosition(at location: CGPoint, in geometry: GeometryProxy) ->
    Emoji.Position {
        let center = geometry.frame(in: .local).center
        return Emoji.Position(
            x: Int((location.x - center.x - pan.width) / zoom),
            y: Int(-(location.y - center.y - pan.height) / zoom)
        )
    }
    
}

extension EmojiArt.Emoji {
    var font: Font {
        Font.system(size: CGFloat(size))
    }
}

extension EmojiArt.Emoji.Position {
    func `in`(_ geometry: GeometryProxy) -> CGPoint {
        let center = geometry.frame(in: .local).center
        return CGPoint(x: center.x + CGFloat(x), y: center.y - CGFloat(y))
    }
}

extension Set {
    mutating func toggleMembership(of member: Element) {
        if contains(member) {
            remove(member)
        } else {
            insert(member)
        }
    }
}

struct ScrollingEmojis: View {
    let emojis: [String]
    
    init(_ emojis: String) {
        self.emojis = emojis.uniqued.map(String.init)
    }
    
    var body: some View {
        ScrollView(.horizontal) {
            HStack {
                ForEach(emojis, id: \.self) { emoji in
                    Text(emoji)
                        .draggable(emoji)
                }
            }
        }
    }
}

struct EmojiArtDoumentView_Previews: PreviewProvider {
    static var previews: some View {
        EmojiArtDocumentView(document: EmojiArtDocument())
            .environment(PaletteStore(name: "Preview"))
    }
}
