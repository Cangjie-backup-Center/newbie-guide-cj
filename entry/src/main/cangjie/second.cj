/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

@Entry
@Component
public class Second {
    private var builder: ?HighLightGuideBuilder = Option<HighLightGuideBuilder>.None
    private var controller: ?Controller = Option<Controller>.None

    protected override func aboutToAppear() {
        this.builder = HighLightGuideBuilder().setLabel("guide2").alwaysShow(true) // 总是显示，调试时可以打开
            .addGuidePage(
            GuidePage.newInstance()
                .addHighLight(RectF(left: 0.0, top: 310.0, right: 200.0, bottom: 360.0))
                .setHighLightIndicator(this.FirstIndicator)
            )
    }

    func build() {
        Column() {
              Stack() {
                HighLightGuideComponent(
                    highLightContainer: this.HighLightComponent, //蒙版UI组件
                    currentHLIndicator: currentHLIndicator, //null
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
    private func HighLightComponent() {
        Column() {
            Row() {
                Button("首页").id("rectfshouye").onClick({
                    => Router.back()
                })
                Button("对话框形式").enabled(false)
                Button("Anchor").enabled(false)
                Button("监听").enabled(false)
            }.margin(top: 10)
        }.alignItems(HorizontalAlign.Start).width(100.percent).height(40.percent)

        Column() {
            Button("指定RectF高亮").id("rectf").onClick({
                => if (let Some(controller) <- this.controller) {
                    controller.show()
                }
            })
            Button("多页引导页").enabled(false)
            Button("参数输入页").enabled(false)
        }.position(x: 0.px, y: 40.percent)
    }

    @Builder
    private func currentHLIndicator() {}

    @Builder
    private func FirstIndicator() {
        Column() {
            Image(@r(app.media.icon)).id("rectfback").width(300.px).height(300.px).position(x: 35.percent, y: 30.percent)
        }.width(100.percent).height(100.percent).justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center)
    }

}
