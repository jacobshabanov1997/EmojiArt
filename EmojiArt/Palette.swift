//
//  Palette.swift
//  EmojiArt
//
//  Created by Jacob  on 19.02.2026.
//

import Foundation

struct Palette: Identifiable {
    var name: String
    var emojis: String
    var id = UUID()
    
    static let builtins = [
        Palette(name: "Vehicles", emojis: "✈️🚀🚗🚘🚙🛫🛬🛵🚌🚐🚛🚜🛴🚊🚲🚕🚔🚚🚞🚉🚢🚒🚓🚂🚁🛞🚟🛺🚝🚆🛻🚃🚋⛴️⛵️🚈🚄🚎🛩️🚡🚤🚠🏍️🚇🚖🏎️🛥️🚅🛳️"),
        Palette(name: "Sports", emojis: "⚽️🏀🏈⚾️🥎🎾🏐🏉🏓🎳🏸🏒🏏🥊🏅🥏🏂🎿🚴⛳️🥋🤼🤺🤾⛹️🏹🏌️🎽🏟️🥌🥅⛷️🏊⛸️🏎️🚵🤽🏇🧗"),
        Palette(name: "Music", emojis: "🎶🎼🎵🎤🎧🎸🥁🎹🎺🎻🧑‍🎤🪉🪗🪈🪇🪕🪘"),
        Palette(name: "Animals", emojis: "🐈🐈‍⬛🐕‍🦺🦮🐕🐩🐇🦔🐿️🦝🦡🐖🐗🐄🐂🐃🦬🐴🐎🦋🦄🐐🧸🐍🐝🐒🦍🦅🐥🐟🦆🐢🐞🦖🐠🐓🐅🦀🐔🦃🐛🐑🐬🐘🦎🦌🐺🦉🐳🐜🦇🦕🐧🦗🐌🦒🦜🐤🐡🦞🦘🦙🐪🦐🐦🐊🦓🦏🦑🦂🦛🐏🦈🪱🦫🪼🦥🪸🦨🦣🪰🪿🦩🦧🕷️🦤🦚🦭🐉🐦‍⬛🐆🐦‍🔥🦢🐫🦦🐋🐚🕊️🏇"),
        Palette(name: "Animal Faces", emojis: "🐱🐶🐰🐭🐹🦊🐻🐻‍❄️🐼🐨🐷🫎🐮🙈🙊🐸🐯🦁🐙"),
        Palette(name: "Flora", emojis: "🌹🌸💐🌺🌷🌻🍀🌲🥀🌴🌼 🌵🌳🍁🍄🪻🪷🍄‍🟫🪾🫛"),
        Palette(name: "Weather", emojis: "🌡️☁️☀️🌤️🌥️⛅️🌦️🌧️🌨️⛈️🌩️⚡️❄️🌪️💨🌈🌊💧"),
        Palette(name: "COVID", emojis: "🥴🤧😷😵🤒"),
        Palette(name: "Faces", emojis: "😘🤣😭😍😊🥰😁🙄🥺😉😅😢🤪😩😳😔☺️🤔🤗😜🙂😎😡😒😆☹️😏🥳😄😃🙃😞😋😌😱🤩😕🥴🤤😑😫🤮🤭😝😐😇😤🤢🥵🤨😴🤬😛🙁😈😥😚🧐😪💩🤓🤡😓🥶🤯😖🤫🤧😣😮🌚😰😟😗😷😶🤑🤠😙😲😠😯😵🤐😨🤕😂🤒🌝😧👿👹🤥👽😦👶🫠🫩🥸🥱😵‍💫🫨🫣🫥🫢😮‍💨🥲🫡🫤🥹")
    ]
}
