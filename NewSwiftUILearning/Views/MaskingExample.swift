//
//  MaskingExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 2/2/26.
//

import SwiftUI

struct MaskingExample: View {
    var body: some View {
        VStack {
            Image(systemName: "envelope.badge.fill")
                .foregroundColor(Color.blue)
                .font(.system(size: 128, weight: .regular))

            Image(systemName: "envelope.badge.fill")
                .foregroundColor(Color.blue)
                .font(.system(size: 128, weight: .regular))
                .mask {
                    Rectangle().opacity(0.1)
                }

            RoundedRectangle(cornerRadius: 30)
                .fill(.blue)
                .reversedMask {
                    Image(systemName: "heart.fill")
                        .resizable()
                        .scaledToFit()
                        .padding()
                }
                .padding()

            RoundedRectangle(cornerRadius: 30)
                .fill(.blue)
                .mask {
                    Image(systemName: "heart.fill")
                        .resizable()
                        .scaledToFit()
                        .padding()
                }
                .padding()
        }
    }
}

extension View {
    func reversedMask<M: View>(
        alignment: Alignment = .center,
        @ViewBuilder mask: () -> M
    ) -> some View {
        overlay(alignment: alignment) {
            mask()
                .blendMode(.destinationOut)
        }
        .compositingGroup()
    }
}

#Preview {
    MaskingExample()
}
