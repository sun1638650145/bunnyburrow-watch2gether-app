//
//  Copyright © 2024-2026 Steve R. Sun. All rights reserved.
//
//  SettingsViewRow.swift
//  MacWatch2Gether
//
//  Created by Steve R. Sun on 2026/12/25.
//

import SwiftUI

/// `SettingsViewRow`是用于设置`SettingsView`中行视图的视图修饰符.
struct SettingsViewRow: ViewModifier {
    func body(content: Content) -> some View {
        HStack {
            content

            Spacer()
        }
        .padding(15)
        .background(Color.primary.opacity(0.05))
    }
}

#Preview {
    Text("Hello, World!")
        .modifier(SettingsViewRow())
}
