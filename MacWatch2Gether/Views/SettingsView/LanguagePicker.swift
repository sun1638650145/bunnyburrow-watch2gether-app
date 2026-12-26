//
//  Copyright © 2024-2026 Steve R. Sun. All rights reserved.
//
//  LanguagePicker.swift
//  MacWatch2Gether
//
//  Created by Steve R. Sun on 2026/12/26.
//

import AppKit
import Foundation
import SwiftUI

/// `LanguagePicker`是用于语言选择的视图, 允许用户选择应用显示的语言.
struct LanguagePicker: View {
    @Environment(AppSettings.self) var appSettings

    /// 是否呈现提示信息.
    @State private var isPresented: Bool = false

    /// 等待用户确认的新语言对应的标签.
    @State private var pendingLanguageTag: String?

    /// 应用显示语言对应的标签绑定.
    private var languageTagBinding: Binding<String> {
        Binding<String>(
            get: { appSettings.languageTag },
            set: {
                guard $0 != appSettings.languageTag else {
                    return
                }

                /// 暂存新的语言标签, 等待用户确认后再写入.
                pendingLanguageTag = $0

                isPresented = true
            }
        )
    }

    var body: some View {
        HStack {
            Text("Language")

            Spacer()

            Picker("Language", selection: languageTagBinding, content: {
                ForEach(AppLanguage.allCases, content: { language in
                    Text(language.name)
                        .tag(language.tag)
                })
            })
            .alert("Confirm Language Change", isPresented: $isPresented, actions: {
                Button(role: .cancel, action: {
                    pendingLanguageTag = nil
                }, label: {
                    Text("Cancel")
                })

                Button(action: {
                    /// 用户确认后写入新的语言标签.
                    if let languageTag = pendingLanguageTag {
                        appSettings.languageTag = languageTag
                    }

                    pendingLanguageTag = nil

                    restartApplication()
                }, label: {
                    Text("OK")
                })
            }, message: {
                Text("Language changes take effect after restarting the app. Restart now?")
            })
            /// 隐藏`Picker`的标签.
            .labelsHidden()
        }
    }

    /// 重新启动应用程序.
    private func restartApplication() {
        let configuration = NSWorkspace.OpenConfiguration()

        /// 创建一个新的应用程序实例.
        configuration.createsNewApplicationInstance = true

        /// 根据应用程序的`bundleURL`启动新的实例.
        NSWorkspace.shared.openApplication(
            at: Bundle.main.bundleURL,
            configuration: configuration,
            completionHandler: { _, error in
                DispatchQueue.main.async(execute: {
                    if let error = error {
                        /// 显示错误提示信息.
                        NSApplication.shared.presentError(error)
                    } else {
                        /// 关闭当前的实例.
                        NSApplication.shared.terminate(nil)
                    }
                })
            }
        )
    }
}

#Preview {
    let appSettings = AppSettings()

    LanguagePicker()
        .environment(appSettings)
        .padding(10)
}
