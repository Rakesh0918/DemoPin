//
//  PinInputView.swift
//  DemoPin
//
//  Created by Rakesh on 31/01/26.
//

import SwiftUI

struct PinInputView: View {

    let length: Int
    let onComplete: (String) -> Void

    @State private var pin: String = ""
    @State private var isSecure: Bool = true
    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(spacing: 24) {

            // PIN BOXES
            HStack(spacing: 12) {
                ForEach(0..<length, id: \.self) { index in
                    PinBoxView(
                        isFilled: index < pin.count,
                        character: character(at: index),
                        isSecure: isSecure
                    )
                    .frame(maxWidth: .infinity)
                }
            }
            .padding(.horizontal, 16)

            // SHOW / HIDE
            Button {
                isSecure.toggle()
            } label: {
                Label(
                    isSecure ? "Show PIN" : "Hide PIN",
                    systemImage: isSecure ? "eye.slash" : "eye"
                )
                .font(.subheadline)
            }
        }
        .contentShape(Rectangle())
        .onTapGesture { isFocused = true }
        .background(hiddenTextField)
        .onAppear { isFocused = true }
    }

    // MARK: - Helpers
    private func character(at index: Int) -> Character? {
        guard index < pin.count else { return nil }
        return pin[pin.index(pin.startIndex, offsetBy: index)]
    }

    // MARK: - Hidden TextField
    private var hiddenTextField: some View {
        TextField("", text: Binding(
            get: { pin },
            set: handleInput
        ))
        .keyboardType(.numberPad)
        .textContentType(.oneTimeCode)
        .focused($isFocused)
        .foregroundColor(.clear)
        .accentColor(.clear)
        .frame(width: 0, height: 0)
        .opacity(0.01)
    }

    private func handleInput(_ value: String) {
        pin = String(value.filter(\.isNumber).prefix(length))

        if pin.count == length {
            isFocused = false
            onComplete(pin)
        }
    }
}
