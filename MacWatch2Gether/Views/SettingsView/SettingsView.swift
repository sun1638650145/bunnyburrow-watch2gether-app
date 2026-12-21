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
        List(content: {
            Section(content: {
                HStack(content: {
                    Spacer()

                    Text("Watch2Gether")
                        .bold()
                        .font(.largeTitle)

                    Spacer()
                })
                /// 隐藏当前行的分隔符.
                .listRowSeparator(.hidden)
            })

            Section(content: {
                LanguagePicker()
            })
        })
        .background(content: {
            SettingsWindowView()
        })
        .frame(width: 300, height: 600)
        .navigationTitle("Settings")
        /// 隐藏标题栏的背景.
        .toolbarBackgroundVisibility(.hidden, for: .windowToolbar)
    }
}

#Preview {
    let appSettings = AppSettings()

    SettingsView()
        .environment(appSettings)
}
