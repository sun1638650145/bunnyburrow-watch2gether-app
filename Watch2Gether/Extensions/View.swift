//
//  Copyright © 2024-2026 Steve R. Sun. All rights reserved.
//
//  View.swift
//  Watch2Gether
//
//  Created by Steve R. Sun on 2024/11/8.
//

import SwiftUI
#if os(iOS)
import UIKit
#endif

extension View {
    /// 为`View`添加版权信息的样式.
    ///
    /// - Returns: 应用`copyright`样式后的视图.
    func copyright() -> some View {
        self.modifier(Copyright())
    }

    /// 为`View`应用液态玻璃(Liquid Glass)效果.
    ///
    /// - Parameters:
    ///   - tintColor: 为液态玻璃(Liquid Glass)添加的颜色.
    ///   - isInteractive: 控制`View`是否可用于交互操作的布尔值.
    /// - Returns: 应用`glassEffectCompat`样式后的视图.
    func glassEffectCompat(tintColor: Color? = nil, isInteractive: Bool = false) -> some View {
        self.modifier(GlassEffectCompat(tintColor: tintColor, isInteractive: isInteractive))
    }

    /// 为`View`添加隐藏主页指示器(Home Indicator)的功能(只适用于`iOS`平台).
    ///
    /// - Returns: 应用`hideHomeIndicator`后的视图.
    #if os(iOS)
    func hideHomeIndicator() -> some View {
        self.modifier(HideHomeIndicator())
    }
    #endif

    /// 为`View`添加点击隐藏键盘的功能(只适用于`iOS`平台).
    ///
    /// - Returns: 应用`hideKeyboard`后的视图.
    #if os(iOS)
    func hideKeyboard() -> some View {
        self.modifier(HideKeyboard())
    }
    #endif

    /// 为`View`添加键盘自适应的功能(只适用于`iOS`平台).
    ///
    /// - Parameters:
    ///   - keyboardRestBottomInset: 键盘隐藏时的底部间距, 用于避免主页指示器(Home indicator)遮挡.
    /// - Returns: 应用`keyboardAdaptive`后的视图.
    #if os(iOS)
    func keyboardAdaptive(keyboardRestBottomInset: CGFloat = 0.0) -> some View {
        self.modifier(KeyboardAdaptive(keyboardRestBottomInset: keyboardRestBottomInset))
    }
    #endif

    /// 为`View`添加识别到双击手势时执行的操作.
    ///
    /// - Parameters:
    ///   - action: 识别到双击手势时调用的闭包.
    /// - Returns: 应用`onDoubleTapGesture`后的视图.
    func onDoubleTapGesture(perform action: @escaping () -> Void) -> some View {
        self.modifier(DoubleTapGesture(action: action))
    }

    /// 为`View`添加识别到滑动手势时执行的操作.
    ///
    /// - Parameters:
    ///   - changedAction: 识别到滑动手势变化时调用的闭包.
    ///   - endedAction: 识别到滑动手势结束时调用的闭包.
    /// - Returns: 应用`onDragGesture`后的视图.
    func onDragGesture(
        changedPerform changedAction: @escaping (DragGesture.Value) -> Void,
        endedPerform endedAction: @escaping (DragGesture.Value) -> Void
    ) -> some View {
        self.modifier(DragGestureModifier(changedAction: changedAction, endedAction: endedAction))
    }

    /// 检测设备旋转并执行相应的操作(只适用于`iOS`平台).
    ///
    /// - Parameters:
    ///   - action: 设备旋转时调用的闭包.
    /// - Returns: 应用`onRotate`后的视图.
    #if os(iOS)
    func onRotate(perform action: @escaping (UIDeviceOrientation) -> Void) -> some View {
        self.modifier(DeviceRotation(action: action))
    }
    #endif

    /// 为`View`添加识别到缩放(包括缩小和放大)手势时执行的操作(只适用于`iOS`平台).
    ///
    /// - Parameters:
    ///   - scaleDownAction: 识别到缩小手势时调用的闭包.
    ///   - scaleUpAction: 识别到放大手势时调用的闭包.
    /// - Returns: 应用`onScaleGesture`后的视图.
    #if os(iOS)
    func onScaleGesture(
        scaleDownPerform scaleDownAction: @escaping () -> Void,
        scaleUpPerform scaleUpAction: @escaping () -> Void
    ) -> some View {
        self.modifier(ScaleGesture(scaleDownAction: scaleDownAction, scaleUpAction: scaleUpAction))
    }
    #endif

    /// 为`View`添加同时识别到滑动手势时执行的操作(只适用于`macOS`平台).
    ///
    /// - Parameters:
    ///   - changedAction: 识别到滑动手势变化时调用的闭包.
    ///   - endedAction: 识别到滑动手势结束时调用的闭包.
    /// - Returns: 应用`onSimultaneousDragGesture`后的视图.
    #if os(macOS)
    func onSimultaneousDragGesture(
        changedPerform changedAction: @escaping (DragGesture.Value) -> Void,
        endedPerform endedAction: @escaping (DragGesture.Value) -> Void
    ) -> some View {
        self.modifier(SimultaneousDragGesture(changedAction: changedAction, endedAction: endedAction))
    }
    #endif

    /// 为`View`添加从右向左滑动的样式.
    ///
    /// - Parameters:
    ///   - duration: 滑动动画持续的时间(秒).
    ///   - isPaused: 控制滑动动画是否暂停的绑定布尔值.
    /// - Returns: 应用`rightToLeftSlide`样式后的视图.
    func rightToLeftSlide(duration: Double = 10.0, isPaused: Binding<Bool> = .constant(false)) -> some View {
        self.modifier(RightToLeftSlide(duration: duration, isPaused: isPaused))
    }

    /// 为`SettingsView`中的行添加样式(只适用于`macOS`平台).
    ///
    /// - Returns: 应用`settingsViewRow`样式后的视图.
    #if os(macOS)
    func settingsViewRow() -> some View {
        self.modifier(SettingsViewRow())
    }
    #endif
}
