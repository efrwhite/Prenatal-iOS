//
//  DisplayTypeSubview.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 12/11/26.
//
import SwiftUI

struct DisplayTypeSubview<Content: View>: View {
    let displayType: DisplayType
    @ViewBuilder let content: Content

    var body: some View {
        switch displayType {
        case .singleRow:
            VStack(alignment: .center) {
                content
            }
        default:
            HStack(alignment: .center) {
                content
            }
        }
    }
}
