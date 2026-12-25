//
//  Copyright © 2024-2026 Steve R. Sun. All rights reserved.
//
//  SettingsViewRow.swift
//  MacWatch2Gether
//
//  Created by Steve R. Sun on 2026/12/25.
//

import SwiftUI

/// `SettingsViewRow`是`SettingsView`中使用的行视图.
struct SettingsViewRow<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        HStack {
            content

            Spacer()
        }
        .padding(15)
        .background(Color.primary.opacity(0.05))
    }
}

#Preview {
    SettingsViewRow(content: {
        Text("Hello, World!")
    })
}
