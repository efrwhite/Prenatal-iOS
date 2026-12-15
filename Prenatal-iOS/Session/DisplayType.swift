//
//  DisplayType.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 12/10/26.
//
enum DisplayType: Decodable, Hashable, Equatable {
    case singleRow
    case singleColumn
    case wrappedRow
    case table(columns: Int, rows: Int)
    
    init(from decoder: Decoder) throws {
        // Will automatically re-throw an error, if one occurs
        let surrogate = try decoder.singleValueContainer().decode(String.self)
        
        // Since DisplayType is NOT a raw-value enum, we can't just check for a match by name directly
        // Since there is also no need to implement encodng logic, we can just check the strings here
        switch surrogate {
        case "singleRow": self = .singleRow
        case "singleColumn": self = .singleColumn
        case "wrappedRow": self = .wrappedRow
        // While the case is used, it isn't something intended to be denoted directly in the JSON...
        case "table": throw DecodingError.typeMismatch(DisplayType.self, DecodingError.Context(
            codingPath: decoder.codingPath,
            debugDescription: "\"Table\" DisplayType cannot be directly used!")
        )
        default:
            // Test for a table String
            // Format is "NxNtable", so ensure 'x' and "table" are present
            guard surrogate.hasSuffix("table") && surrogate.contains("x") else {
                throw DecodingError.dataCorrupted(DecodingError.Context(
                    codingPath:decoder.codingPath,
                    debugDescription: "DisplayType surrogate is not of \"Table\" format!")
                )
            }
            
            let split = surrogate.dropLast(5).split(separator: "x")
            // There should only be one 'x' and therefore two numbers
            guard split.count == 2 else {
                throw DecodingError.dataCorrupted(DecodingError.Context(
                    codingPath:decoder.codingPath,
                    debugDescription: "DisplayType surrogate has too many splits!")
                )
            }
            
            // If these fail, an exception will be thrown out of the parser entirely
            let columns = Int(split[0])!
            let rows = Int(split[1])!
            // Int values parsed, but need to validate they're sensible
            guard columns > 0 && rows > 0 else {
                throw DecodingError.dataCorrupted(DecodingError.Context(
                    codingPath:decoder.codingPath,
                    debugDescription: "DisplayType surrogate has negative or 0 columns or rows!")
                )
            }
            
            // Everything succeeded, so set the case and move on
            self = .table(columns: columns, rows: rows)
        }
    }
}
