//
//  NavigationButtonView.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 12/8/26.
//
import SwiftUI

struct NavigationButtonView: View {

    let text: String
    let destination: Int

    @Environment(SessionState.self) private var sessionState

    // This is stupid simple, and could go in PageBlockView if it ever incorporates a state reference
    var body: some View {
        Button(action: { sessionState.goToPage(newPage: destination) }) {
            Text(text)
        }
        .buttonStyle(TabledFilledStyle())
    }
}
