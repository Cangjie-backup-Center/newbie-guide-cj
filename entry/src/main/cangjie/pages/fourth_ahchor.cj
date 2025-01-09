/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry.pages

import ohos.state_macro_manage.*

@Component
public class FourthAnchor {
    private var builder: ?HighLightGuideBuilder = None
    private var controller: ?Controller = None

    protected override func aboutToAppear() {
        let onDrewListener: OnHighLightDrewListener = MyHighLightDrew()
        let options = HighLightOptionsBuilder().setOnHighLightDrewListener(onDrewListener).build()
        this.builder = HighLightGuideBuilder().setLabel("guide4").alwaysShow(true) // 总是显示，调试时可以打开
            .addGuidePage(
            GuidePage.newInstance().addHighLightWithOptions("anchor", shape: HighLightShape.CIRCLE, options: options).
            setHighLightIndicator(this.CircleIndicator))
    }
    var pageInfo: NavPathStack = NavPathStack()
    func build() {
        NavDestination() {
            Column() {
                Column() {
                    HighLightGuideComponent(
                        highLightContainer: this.HighLightComponent,
                        currentHLIndicator: currentHLIndicator,
                        builder: this.builder,
                        globalContext: getContext(),
                        onReady: {
                            controllerParam: Controller => this.controller = controllerParam
                        }
                    )
                }.width(100.percent).height(40.percent).position(x: 0, y: 0)

                Column(10) {
                    Button("指定RectF高亮").enabled(false)
                    Button("多页引导页").enabled(false)
                    Button("参数输入页").enabled(false)
                }.position(x: 0.px, y: 40.percent)
            }.width(100.percent)
        }.onReady({
            context => pageInfo = context.pathStack
        }).onBackPressed({
            => false
        })
    }

    @Builder
    private func HighLightComponent() {
        Column() {
            Row() {
                Button("首页").onClick({
                    evt => Router.back()
                })
                Button("对话框形式").enabled(false)
                Button("Anchor").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                    }
                }).id("anchor")
                Button("监听").enabled(false)
            }.margin(top: 10)
        }.alignItems(HorizontalAlign.Start).width(100.percent).height(40.percent)
    }

    @Builder
    private func CircleIndicator() {
        Column() {
            Text("组件内传入的highLightContainer布局的大小限制引导页布局的大小").height(
                100.percent).textAlign(TextAlign.Center).width(80.percent).fontColor(Color.WHITE)
        }.width(90.percent).height(20.percent).align(Alignment.TopStart).position(x: 10.percent, y: 300.px)
    }

    @Builder
    private func currentHLIndicator() {}
}
class MyHighLightDrew <: OnHighLightDrewListener {
    public func onHighLightDrew(context2d: CanvasRenderingContext2D, rectF: RectF) {
        context2d.strokeStyle(0xffffff)
        let radius = max(rectF.getWidth(), rectF.getHeight()) / 2.0 + 10.0
        context2d.arc(rectF.getCenterX(), rectF.getCenterY(), radius - 10.0, 0.0, 360.0, false)
        context2d.fill()
        context2d.lineWidth(5)
        context2d.setLineDash([20.0, 20.0])
        context2d.arc(rectF.getCenterX(), rectF.getCenterY(), radius, 0.0, 360.0, false)
        context2d.stroke()
    }
}