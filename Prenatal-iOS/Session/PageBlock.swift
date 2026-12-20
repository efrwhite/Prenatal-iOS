//
//  PageBlock.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 9/21/26.
//
import SwiftUI

enum PageBlock: Decodable, Hashable, Identifiable, Equatable {
    case text(data: String)
    case title(data: String)
    case image(name: String)
    case list(type: ListType, elements: [PageBlock])
    case horizontalRule

    case boxed(backgroundColor: Color, elements: [PageBlock])
    case chips(savedName: String, displayType: DisplayType, choices: [String], multiSelect: Bool)
    case accordion(displayType: DisplayType, choices: [AccordionChoice], defaultElements: [PageBlock])
    case input(savedName: String, size: String, watermark: String) // is size a String, though?
    case navigationButton(text: String, destination: Int)
    case showIfSaved(check: [String], elements: [PageBlock])

    // Enables Identifiable; works because Hashables are able to be used as identifiers
    var id: Self {
        self
    }

    // Can be called directly to flatten a .list instance with no fuss
    // Works on non-lists too, but will do nothing useful
    @FlattenedListBuilder
    var flattened: [FlattenedListElement] {
        self
    }
}

// Color does not have a default serialization implementation, so have to specify
extension Color : Decodable {
    public init(from decoder: Decoder) throws {
        // Will automatically re-throw an error, if one occurs
        let surrogate = try decoder.singleValueContainer().decode(String.self)
        
        // Strips the first character from the String (should be '#') so it can be parsed as a hex number
        // Apparently, making substrings using Int literals is not allowed
        let colorString = String(surrogate[surrogate.index(after: surrogate.startIndex)...])
        
        // The number is hexadecimal, so make sure to specify...
        // Will also automatically re-throw an error, if one occurs
        let colorInt = Int(colorString, radix: 16)!
        
        self.init(
            .sRGB,
            red: Double((colorInt >> 16) & 0xff) / 255,
            green: Double((colorInt >> 08) & 0xff) / 255,
            blue: Double((colorInt >> 00) & 0xff) / 255,
            opacity: 1 // No opacity selection here, so far
        )
    }
}
