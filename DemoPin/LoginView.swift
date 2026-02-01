//
//  LoginView.swift
//  DemoPin
//
//  Created by Rakesh on 01/02/26.
//

import SwiftUI

struct LoginView: View {

    var body: some View {
        VStack(spacing: 40) {

            Text("Enter your PIN")
                .font(.title2)
                .fontWeight(.semibold)

            PinInputView(length: 6) { pin in
                print("LOGIN PIN:", pin)
                // Call API / validate PIN
            }

            Spacer()
        }
        .padding(.top, 60)
    }
}

#Preview {
    LoginView()
}
