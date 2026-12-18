//
//  Copyright © 2024-2026 Steve R. Sun. All rights reserved.
//
//  PersonalInformationSettingsButton.swift
//  Watch2Gether
//
//  Created by Steve R. Sun on 2026/12/18.
//

import SwiftUI

/// `PersonalInformationSettingsButton`是用于显示用户个人信息并打开`SettingsView`的按钮.
struct PersonalInformationSettingsButton: View {
    @Environment(User.self) var user

    var body: some View {
        NavigationLink(destination: {
            SettingsView()
        }, label: {
            VStack {
                Image(base64: user.avatar ?? "")
                    .resizable()
                    .scaledToFill()
                    .clipShape(Circle())
                    .frame(width: 50, height: 50)
                    .overlay(content: {
                        Circle().stroke(Color.avatarBorder, lineWidth: 2)
                    })

                MarqueeText(user.name, duration: 6.0, color: .foreground, font: .footnote)
            }
            .frame(width: 60, height: 80)
        })
    }
}

#Preview {
    let user = User()

    PersonalInformationSettingsButton()
        .environment(user)
}
