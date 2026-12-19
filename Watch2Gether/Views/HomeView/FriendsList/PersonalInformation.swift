//
//  Copyright © 2024-2026 Steve R. Sun. All rights reserved.
//
//  PersonalInformation.swift
//  Watch2Gether
//
//  Created by Steve R. Sun on 2026/12/19.
//

import SwiftUI

/// `PersonalInformation`是用于显示用户个人信息的视图.
struct PersonalInformation: View {
    @Environment(User.self) var user

    var body: some View {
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
    }
}

#Preview {
    let user = User()

    PersonalInformation()
        .environment(user)
}
