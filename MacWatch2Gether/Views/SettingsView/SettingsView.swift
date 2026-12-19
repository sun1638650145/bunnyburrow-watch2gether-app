//
//  Copyright © 2024-2026 Steve R. Sun. All rights reserved.
//
//  SettingsView.swift
//  MacWatch2Gether
//
//  Created by Steve R. Sun on 2026/12/18.
//

import SwiftUI

/// `SettingsView`是设置视图.
struct SettingsView: View {
    var body: some View {
        ZStack {
            Text("Watch2Gether")
                .bold()
                .font(.largeTitle)
        }
        .background(content: {
            SettingsWindowView()
        })
        .frame(width: 800, height: 600)
        .navigationTitle("Settings")
        /// 隐藏标题栏的背景.
        .toolbarBackgroundVisibility(.hidden, for: .windowToolbar)
    }
}

#Preview {
    SettingsView()
}
