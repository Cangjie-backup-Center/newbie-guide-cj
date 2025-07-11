/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

@Entry
@Component
class FifthListener {
    private var builder: ?HighLightGuideBuilder = None
    private var controller: ?Controller = None

    protected override func aboutToAppear() {
        let visibleChangeListener: OnGuideChangedListener = MyOnGuideChangedListener()
        this.builder = HighLightGuideBuilder().setLabel("guide5").alwaysShow(true) // 总是显示，调试时可以打开
            .addGuidePage(
            GuidePage.newInstance().addHighLight("Listener").setHighLightIndicator(this.FirstIndicator)
            ).setOnGuideChangedListener(visibleChangeListener)

    }

    func build() {
        Column() {
            Stack() {
                HighLightGuideComponent(
                    highLightContainer: this.HighLightComponent,
                    currentHLIndicator: currentHLIndicator,
                    builder: this.builder,
                    globalContext: globalAbilityContext,
                    onReady: {
                        controllerParam: Controller => this.controller = controllerParam
                    }
                )
            }.width(100.percent).height(100.percent)
        }.width(100.percent)
    }
    @Builder
    private func currentHLIndicator() {}

    @Builder
    private func FirstIndicator() {
        Column() {
            Image(@r(app.media.icon)).id("listenerback").width(300.px).height(300.px).position(x: 35.percent, y: 30.percent)
        }.width(100.percent).height(100.percent).justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center)
    }

    @Builder
    private func HighLightComponent() {
        Column() {
            Row() {
                Button("首页").id("listenershouye").onClick({
                    evt => Router.back()
                })
                Button("对话框形式").enabled(false)
                Button("Anchor").enabled(false)
                Button("监听").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                    }
                }).id("Listener")
            }.margin(top: 10)
        }.alignItems(HorizontalAlign.Start).width(100.percent).height(40.percent)

        Column() {
            Button("指定RectF高亮").enabled(false)
            Button("多页引导页").enabled(false)
            Button("参数输入页").enabled(false)
        }.position(x: 0.px, y: 40.percent)
    }
}

class MyOnGuideChangedListener <: OnGuideChangedListener {
    public func onShowed(controller: Controller) {
        PromptAction.showToast(message: "引导页显示")
    }
    public func onRemoved(controller: Controller) {
        PromptAction.showToast(message: "引导页消失")
    }
}
