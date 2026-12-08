//
//  Copyright © 2024-2026 Steve R. Sun. All rights reserved.
//
//  SettingsView.swift
//  Watch2Gether
//
//  Created by Steve R. Sun on 2026/10/23.
//

import SwiftUI

/// `SettingsView`是设置视图.
struct SettingsView: View {
    @Environment(User.self) var user
    @Environment(WebSocketClient.self) var webSocketClient

    /// 用户的头像的Base-64.
    @AppStorage("Account.avatar") private var avatar: String?

    /// 用户的昵称.
    @AppStorage("Account.name") private var name: String = ""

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
                Text("Language")

                Text("Clear Cache")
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
        .hideKeyboard()
        .navigationTitle("Settings")
    }
}

#Preview {
    let user = User()
    let webSocketClient = WebSocketClient()

    SettingsView()
        .environment(user)
        .environment(webSocketClient)
}
