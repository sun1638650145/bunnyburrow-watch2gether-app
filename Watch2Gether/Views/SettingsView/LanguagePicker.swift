//
//  Copyright © 2024-2026 Steve R. Sun. All rights reserved.
//
//  LanguagePicker.swift
//  Watch2Gether
//
//  Created by Steve R. Sun on 2026/12/11.
//

import SwiftUI

/// `LanguagePicker`是用于语言选择的视图, 允许用户选择应用显示的语言.
struct LanguagePicker: View {
    @Environment(AppSettings.self) var appSettings

    /// 是否呈现提示信息.
    #if os(macOS)
    @State private var isPresented: Bool = false
    #endif

    /// 应用显示语言对应的标签绑定.
    private var languageTagBinding: Binding<String> {
        Binding<String>(
            get: { appSettings.languageTag },
            set: {
                guard $0 != appSettings.languageTag else {
                    return
                }

                appSettings.languageTag = $0

                #if os(macOS)
                isPresented = true
                #endif
            }
        )
    }

    var body: some View {
        Picker("Language", selection: languageTagBinding, content: {
            ForEach(AppLanguage.allCases, content: { language in
                Text(language.name)
                    .tag(language.tag)
            })
        })
        #if os(macOS)
        .alert("Confirm Language Change", isPresented: $isPresented, actions: {
            Button(role: .cancel, action: {
                // ...
            }, label: {
                Text("Cancel")
            })

            Button(action: restartApplication, label: {
                Text("OK")
            })
        }, message: {
            Text("Language changes take effect after restarting the app. Restart now?")
        })
        #endif
    }

    /// 重新启动应用程序.
    #if os(macOS)
    private func restartApplication() {
        // ...
    }
    #endif
}

#Preview {
    let appSettings = AppSettings()

    List {
        LanguagePicker()
            .environment(appSettings)
    }
}
