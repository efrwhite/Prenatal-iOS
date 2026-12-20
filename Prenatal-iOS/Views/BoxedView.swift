//
//  BoxedView.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 12/15/26.
//
import SwiftUI

struct BoxedView : View {
    
    let backgroundColor: Color
    let elements: [PageBlock]
    
    var body: some View {
        VStack {
            ForEach (elements) { element in
                PageBlockView(block: element)
            }
        }
        .padding()
        // TODO Style externally?
        .background(RoundedRectangle(cornerRadius: 8).fill(backgroundColor))
    }
}
