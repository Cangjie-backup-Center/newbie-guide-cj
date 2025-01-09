/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.pages

internal import tpc.AbilityKit.UIAbilityContext

internal import tpc.UIKit.*
internal import ohos.state_manage.*

internal import highlightguide.*
internal import highlightguide.model.*
internal import highlightguide.core.*
internal import ohos.prompt_action.*
internal import ohos.router.*
internal import std.math.*
internal import std.convert.*
internal import ohos.animator.*
internal import ohos.hilog.*

public func getContext(): UIAbilityContext {
    match (AppStorage.get<UIAbilityContext>("uiAbilityContext")) {
        case None => throw Exception("uiAbilityContext 尚未保存！！！")
        case Some(uiAbilityContext) => uiAbilityContext
    }
}