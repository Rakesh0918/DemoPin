//
//  PinBoxView.swift
//  DemoPin
//
//  Created by Rakesh on 01/02/26.
//

import SwiftUI

struct PinBoxView: View {

    let isFilled: Bool
    let character: Character?
    let isSecure: Bool

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .stroke(
                    isFilled ? Color.green : Color.gray.opacity(0.4),
                    lineWidth: 2
                )
                .frame(height: 55)

            if let character {
                if isSecure {
                    Circle()
                        .fill(Color.green)
                        .frame(width: 15, height: 15)
                } else {
                    Text(String(character))
                        .font(.title2)
                }
            } else {
                Circle()
                    .fill(Color.gray.opacity(0.5))
                    .frame(width: 12, height: 12)
            }
        }
    }
}
