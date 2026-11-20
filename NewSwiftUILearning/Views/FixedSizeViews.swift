//
//  FixedSizeViews.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 6/9/26.
//

import SwiftUI

struct FixedSizeViews: View {
    var body: some View {
        VStack {
            Image("background")
                .resizable()
                .containerRelativeFrame(.vertical, count: 3, span: 2, spacing: 0)

            Text("Here")
                .containerRelativeFrame(.vertical, count: 3, span: 1, spacing: 0)
        }
    }
}

#Preview {
    FixedSizeViews()
}
