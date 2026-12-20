//
//  ButtonStyles.swift
//  Prenatal-iOS
//
//  Created by Naomi Morse on 12/5/26.
//
import SwiftUI

// TODO scale heights?
// TODO using styles removes animation; need new animation explicitly denoted

struct FilledStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(height: 40)
            .foregroundColor(.white)
            .background(Capsule().fill(Color.accentColor))
    }
}

struct TabledFilledStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(maxWidth: .infinity, maxHeight: 40)
            .foregroundColor(.white)
            .background(Capsule().fill(Color.accentColor))
    }
}

struct OutlinedStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(height: 40)
            .foregroundColor(.accentColor)
            .background(Capsule().stroke(.gray))
    }
}

struct TabledOutlinedStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(maxWidth: .infinity, maxHeight: 40)
            .foregroundColor(.accentColor)
            .background(Capsule().stroke(.gray))
    }
}

// ToggleStyle instead of ButtonStyle to set up Toggle-like Buttons
struct ToggleButtonStyle<Content: View>: ToggleStyle {
    @ViewBuilder let content: Content
    
    func makeBody(configuration: Configuration) -> some View {
        Button(action: { configuration.isOn.toggle() } ) {
            // Passed in content rather than a single label, to allow complex toggles
            content
        }
            .padding()
            .frame(height: 40)
            .foregroundColor(configuration.isOn ? .white : .black)
            .background(Capsule().fill(configuration.isOn ? .accentColor : .gray))
    }
}

struct TabledToggleButtonStyle<Content: View>: ToggleStyle {
    @ViewBuilder let content: Content
    
    func makeBody(configuration: Configuration) -> some View {
        Button(action: { configuration.isOn.toggle() } ) {
            // Passed in content rather than a single label, to allow complex toggles
            content
        }
            .padding()
            // Infinite height is redundant if the inner element uses spacers, but just in case...
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .foregroundColor(configuration.isOn ? .white : .black)
            .background(Capsule().fill(configuration.isOn ? .accentColor : .gray))
    }
}
