/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry

import tpc.UIKit.*
import ohos.state_macro_manage.*
import ohos.router.*

import highlightguide.*
import highlightguide.model.*
import highlightguide.core.HighLightGuideBuilder
import highlightguide.core.Controller
import ohos_app_cangjie_entry.pages.*

@HybridComponentEntry
@Component
class Index {
    private var builder: ?HighLightGuideBuilder = Option<HighLightGuideBuilder>.None
    private var controller: ?Controller = Option<Controller>.None
    var routerStack: NavPathStack = NavPathStack()

    protected override func aboutToAppear() {
        this.builder = HighLightGuideBuilder().setLabel("guide1").alwaysShow(true).addGuidePage(
            GuidePage.newInstance().addHighLight('Simple').addHighLight(
            RectF(0.0, top: 310.0, right: 200.0, bottom: 360.0))
        .setHighLightIndicator(this.SimpleIndicator))
    }

    func build() {
        Column {
            Stack() {
                HighLightGuideComponent(
                    highLightContainer: this.HighLightComponent,
                    currentHLIndicator: unsafe {zeroValue<(CustomView) -> ViewBuilder>()},
                    builder: this.builder,
                    globalContext: getContext(),
                    onReady: {
                        controller: Controller => this.controller = controller
                    }
                )
            }
        }.width(100.percent)
    }

    @Builder
    func pageMap(name: String) {
    	if (name == "ThirdDialog") {
            ThirdDialog()
    	} else if (name == "FourthAnchor") {
            FourthAnchor()
    	} else if(name == "FifthListener"){
            FifthListener()
    	} else if(name == "Second") {
            Second()
    	}else if(name == "SixthMultiGuidePage") {
            SixthMultiGuidePage()
    	}else if(name == "InputGuideParams") {
            InputGuideParams()
    	}
    }

    @Builder
    private func HighLightComponent() {
        Navigation(routerStack) {
            Column() {
                Column() {
                    Row() {
                        Button("简单使用").onClick(
                            {
                            => if (let Some(controller) <- this.controller) {
                                controller.show()
                            }
                        }).id("Simple")

                        Button("对话框形式").onClick({
                            => routerStack.pushPath(NavPathInfo(name: "ThirdDialog", param: ""))
                        })
                        Button("Anchor").onClick({
                            => routerStack.pushPath(NavPathInfo(name: "FourthAnchor", param: ""))
                        })
                        Button("监听").onClick({
                            => routerStack.pushPath(NavPathInfo(name: "FifthListener", param: ""))
                        })

                    }.margin(top: 10)
                }.alignItems(HorizontalAlign.Start).width(100.percent).height(40.percent)

                Column(10) {
                    Button("指定RectF高亮").onClick({
                        => routerStack.pushPath(NavPathInfo(name: "Second", param: ""))
                    })
                    Button("多页引导页").onClick({
                        => routerStack.pushPath(NavPathInfo(name: "SixthMultiGuidePage", param: ""))
                    })
                    Button("参数输入页").onClick({
                        => routerStack.pushPath(NavPathInfo(name: "InputGuideParams", param: ""))
                    })
                }.position(x: 0.percent, y: 40.percent)
            }.alignItems(HorizontalAlign.Start).width(100.percent).height(100.percent)
        }.navDestination(bind<String>(pageMap, this))
    }

    @Builder
    private func SimpleIndicator() {
        Text("提示：下一步点击 指示 RectF 高亮").fontColor(0xffffff).position(x: 0, y: 50)
        Image(@r(app.media.icon)).width(300.px).height(300.px).position(x: 40, y: 100)
    }
}
