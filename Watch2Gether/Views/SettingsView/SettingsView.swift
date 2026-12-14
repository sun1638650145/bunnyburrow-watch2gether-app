//
//  Copyright © 2024-2026 Steve R. Sun. All rights reserved.
//
//  SettingsView.swift
//  Watch2Gether
//
//  Created by Steve R. Sun on 2026/10/23.
//

import SwiftUI

/// `SettingsView`是设置视图, 用户可以更新个人信息, 选择应用显示的语言和清理缓存.
struct SettingsView: View {
    @Environment(AppSettings.self) var appSettings
    @Environment(User.self) var user
    @Environment(WebSocketClient.self) var webSocketClient

    /// 用户的头像的Base-64.
    @AppStorage("Account.avatar") private var avatar: String?

    /// 用户的昵称.
    @AppStorage("Account.name") private var name: String = ""

    /// 是否正在清理缓存.
    @State private var isClearingCache: Bool = false

    /// 用户的昵称草稿.
    @State private var nameDraft: String?

    /// 应用的构建号.
    private let build: String = (Bundle.main.infoDictionary?["CFBundleVersion"] as? String)!

    /// 应用的版本号.
    private let version: String = (Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String)!

    /// 用户的昵称绑定: 编辑时使用用户的昵称草稿, 未编辑时显示用户的昵称.
    private var nameBinding: Binding<String> {
        Binding<String>(
            get: { nameDraft ?? name },
            set: { nameDraft = $0 }
        )
    }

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
                .listRowBackground(Color.clear)
            })

            Section(content: {
                HStack(content: {
                    Spacer()

                    AvatarUploader($avatar)
                        .buttonStyle(PlainButtonStyle())
                        .onChange(of: avatar, {
                            /// 清理缓存时, 跳过发送个人信息的更新.
                            guard !isClearingCache else {
                                return
                            }

                            user.updateAvatar(avatar)
                            webSocketClient.sendPersonalInformationUpdate(key: "avatar", value: avatar ?? "")
                        })

                    Spacer()
                })
                .listRowBackground(Color.clear)
            })

            Section("Personal Information", content: {
                HStack(content: {
                    Text("Name")

                    Spacer()

                    MarqueeTextField(text: nameBinding, duration: 12.5, alignment: .trailing, onTextSubmit: { name in
                        guard !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
                            /// 空昵称不覆盖当前用户昵称, 并丢弃草稿.
                            nameDraft = nil
                            return
                        }

                        user.updateName(name)
                        webSocketClient.sendPersonalInformationUpdate(key: "name", value: name)

                        self.name = name
                        nameDraft = nil
                    })
                    .frame(width: 125)
                })

                HStack(content: {
                    Text("Client ID")

                    Spacer()

                    Text(String(user.clientID))
                        .foregroundStyle(Color.secondary)
                })
            })

            Section(content: {
                LanguagePicker()

                Button(action: clearCache, label: {
                    Text("Clear Cache")
                        .foregroundStyle(Color.alertError)
                })
            }, footer: {
                Text(
                    """
                    Clearing the cache will delete your saved user and server information and immediately sign you out.
                    """
                )
            })

            Section(content: {
                // ...
            }, footer: {
                HStack {
                    Spacer()

                    Text("Version \(version) (\(build))")

                    Spacer()
                }
            })
        })
        .navigationTitle("Settings")
        /// 滚动列表时自动隐藏键盘.
        .scrollDismissesKeyboard(.immediately)
    }

    /// 清理缓存并退出登录.
    private func clearCache() {
        isClearingCache = true

        /// 断开与WebSocket服务器的连接.
        webSocketClient.disconnect()

        let keys = [
            "Account.avatar",
            "Account.name",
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
        withAnimation(.linear(duration: 0.3), {
            appSettings.hasAuthenticated = false
            appSettings.isLoggedIn = false
        })
    }
}

#Preview {
    let appSettings = AppSettings()
    let user = User()
    let webSocketClient = WebSocketClient()

    SettingsView()
        .environment(appSettings)
        .environment(user)
        .environment(webSocketClient)
}
