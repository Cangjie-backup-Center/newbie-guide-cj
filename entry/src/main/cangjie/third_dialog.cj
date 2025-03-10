/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.router.*
import highlightguide.*
import highlightguide.model.*
import highlightguide.core.*

@Entry
@Component
class ThirdDialog {
    private var builder: ?HighLightGuideBuilder = None
    private var controller: ?Controller = None

    protected override func aboutToAppear() {
        this.builder = HighLightGuideBuilder().setLabel("guide3").alwaysShow(true) // 总是显示，调试时可以打开
            .addGuidePage(
            GuidePage.newInstance().addHighLight("Dialog").setHighLightIndicator(this.DialogIndicator).
            setEverywhereCancelable(false))
    }

    func build() {
        Column() {
            Stack() {
                HighLightGuideComponent(
                    highLightContainer: this.HighLightComponent,
                    currentHLIndicator: this.currentHLIndicator,
                    builder: this.builder,
                    globalContext: globalAbilityContext,
                    onReady: {
                        controller: Controller => this.controller = controller
                    }
                )
            }.width(100.percent).height(100.percent)
        }.width(100.percent)
    }

    @Builder
    private func currentHLIndicator() {}
    @Builder
    private func HighLightComponent() {
        Column() {
            Row() {
                Button("首页").onClick({
                    evt => Router.back()
                })
                Button("对话框形式").onClick(
                    {
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                    }
                }).id("Dialog")
                Button("Anchor").enabled(false)
                Button("监听").enabled(false)
            }.margin(top: 10.0)
        }.alignItems(HorizontalAlign.Start).width(100.percent).height(40.percent)

        Column() {
            Button("指定RectF高亮").enabled(false)
            Button("多页引导页").enabled(false)
            Button("参数输入页").enabled(false)
        }.position(x: 0.px, y:  40.percent)
    }

    @Builder
    private func DialogIndicator() {
        Column() {
            Text("this like dialog").height(70.percent)
            Divider().height(2.px).backgroundColor(Color.GRAY)
            Button("OK").width(75.percent).onClick(
                {
                evt => if (let Some(controller) <- this.controller) {
                    controller.remove()
                }
            }).margin(top: 2.px)
        }.width(90.percent).height(20.percent).align(Alignment.TopStart).backgroundColor(Color.WHITE).position(
            x: 5.percent, y: 200.px)
    }
}
