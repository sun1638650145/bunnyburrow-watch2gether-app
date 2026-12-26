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
    @Environment(AppSettings.self) var appSettings
    @Environment(WebSocketClient.self) var webSocketClient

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

            LanguagePicker()
                .settingsViewRow()
                .clipShape(RoundedRectangle(cornerRadius: 13))
                .listRowSeparator(.hidden)

            Button(action: clearCache, label: {
                VStack(alignment: .leading, content: {
                    Text("Clear Cache")
                        .foregroundStyle(Color.alertError)

                    Text(
                        """
                        Clearing the cache will delete your saved user and server information\
                         and immediately sign you out.
                        """
                    )
                    .font(.footnote)
                    .foregroundStyle(Color.secondary)
                })
                .contentShape(Rectangle())
            })
            .buttonStyle(PlainButtonStyle())
            .settingsViewRow()
            .clipShape(RoundedRectangle(cornerRadius: 13))
            .listRowSeparator(.hidden)
        })
        .background(content: {
            SettingsWindowView()
        })
        .frame(width: 300, height: 600)
        .navigationTitle("Settings")
        /// 隐藏标题栏的背景.
        .toolbarBackgroundVisibility(.hidden, for: .windowToolbar)
    }

    /// 清理缓存并退出登录.
    private func clearCache() {
        /// 断开与WebSocket服务器的连接.
        webSocketClient.disconnect()

        let keys = [
            "Account.avatar",
            "Account.name",
            "AppleLanguages",
            "Auth.hasAuthenticated",
            "Local.bookmarkData",
            "Server.url",
            "Server.webSocketUrl",
            "Settings.languageTag"
        ]

        for key in keys {
            UserDefaults.standard.removeObject(forKey: key)
        }

        /// 清除认证状态并退出登录.
        withAnimation(.linear(duration: 1), {
            appSettings.hasAuthenticated = false
            appSettings.isLoggedIn = false
        })
    }
}

#Preview {
    let appSettings = AppSettings()
    let webSocketClient = WebSocketClient()

    SettingsView()
        .environment(appSettings)
        .environment(webSocketClient)
}
