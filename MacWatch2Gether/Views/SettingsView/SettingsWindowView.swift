//
//  Copyright © 2024-2026 Steve R. Sun. All rights reserved.
//
//  SettingsWindowView.swift
//  MacWatch2Gether
//
//  Created by Steve R. Sun on 2026/12/19.
//

import SwiftUI

/// `SettingsWindowView`是基于`NSViewRepresentable`实现的配置`SettingsView`所在窗口的视图.
struct SettingsWindowView: NSViewRepresentable {
    func makeNSView(context: Context) -> SettingsWindowNSView {
        let view = SettingsWindowNSView()

        return view
    }

    func updateNSView(_ nsView: SettingsWindowNSView, context: Context) {
        // ...
    }
}

#Preview {
    SettingsWindowView()
}
