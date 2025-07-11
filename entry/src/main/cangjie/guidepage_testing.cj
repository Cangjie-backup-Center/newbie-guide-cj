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
import ohos.hilog.*



class MyHighLightDrew1 <: OnHighLightDrewListener {
    public func onHighLightDrew(context2d: CanvasRenderingContext2D, rectF: RectF) {
        context2d.beginPath()
        context2d.strokeStyle(0xffffff)
        let radius = max(rectF.getWidth(), rectF.getHeight()) / 2.0 + 10.0
        context2d.arc(rectF.getCenterX(), rectF.getCenterY(), radius - 10.0, 0.0, 360.0, anticlockwise: false)
        context2d.fill()
        context2d.lineWidth(5)
        context2d.lineDash([20, 20])
        context2d.arc(rectF.getCenterX(), rectF.getCenterY(), radius, 0.0, 360.0, anticlockwise: false)
        context2d.closePath()
        context2d.stroke()

    }
}

class MyClickListener <: OnClickListener {
    public func onClick(): Unit {
        Hilog.error(0,"","this.is OnClickListener")
    }
}


@Entry
@Component
class GuidePageTest {
    private var builder: ?HighLightGuideBuilder = Option<HighLightGuideBuilder>.None
    private var guidePage: GuidePage = GuidePage.newInstance()
    private var controller: ?Controller = Option<Controller>.None
    private var options: ?HighLightOptions = Option<HighLightOptions>.None

    private var enterAnimatorParam: AnimatorOptions = AnimatorOptions(
        duration: 600,
        easing: "friction",
        delay: 0,
        fill: AnimatorFill.Forwards,
        direction: AnimatorDirection.Normal,
        iterations: 1,
        begin: 0.0,
        end: 1.0
    )
    private var exitAnimatorParam: AnimatorOptions = AnimatorOptions(
        duration: 600,
        easing: "friction",
        delay: 0,
        fill: AnimatorFill.Forwards,
        direction: AnimatorDirection.Normal,
        iterations: 1,
        begin: 1.0,
        end: 0.0
    )

    protected override func aboutToAppear() {
        this.options = HighLightOptionsBuilder()
            .setOnHighLightDrewListener(MyHighLightDrew1())
            .setOnClickListener(MyClickListener())
            .build()

        this.builder = HighLightGuideBuilder()
        .setLabel("lable1")
        .alwaysShow(true)
        .addGuidePage(
            this.guidePage
            .setHighLightIndicator(this.indicator1)
            .setEverywhereCancelable(false)
            .setBackgroundColor(0x9e4891ff)
            .setEnterAnimation(this.enterAnimatorParam)
            .setExitAnimation(this.exitAnimatorParam)
        )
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
    private func HighLightComponent() {
        Column() {
            Row() {
                Button("首页").id("params_shouye").onClick({
                    evt => Router.back()
                })
            }.margin(top: 10)
            Row() {
                Text("guide_shape componentId")
            }.margin(top: 10)

            Row() {
                Button("set  HighLightGuideBuilder").id("setbuilder").onClick({
                    evt =>
                        let builder = HighLightGuideBuilder().setShowCounts(2)

                })
            }.margin(top: 10)

            Row() {
                Button("CIRCLE").id("componentId_circle").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLight("componentId_circle", shape: HighLightShape.CIRCLE)
                        .setEnterAnimation(this.enterAnimatorParam)
                        .setExitAnimation(this.exitAnimatorParam)

                        Hilog.error(0,"","${this.guidePage.getBackgroundColor()}")
                        Hilog.error(0,"","${this.guidePage.getEnterAnimation()?.easing}")
                        Hilog.error(0,"","${this.guidePage.getExitAnimation()?.easing}")
                        Hilog.error(0,"","${this.guidePage.isEverywhereCancelable()}")
                        Hilog.error(0,"","${this.guidePage.isEmpty()}")
                        Hilog.error(0,"","${this.guidePage.getHighLights().size}")
                        Hilog.error(0,"","${controller.isAnimationRunning()}")
                        controller.resetLabel(label: "lable2")
                        Hilog.error(0,"","${this.builder?.getLabel()}")
                    }
                })
                Button("ROUND_RECTANGLE").id("componentId_round").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLight("componentId_round", shape: HighLightShape.ROUND_RECTANGLE, round: 5.0, padding: 1.0)
                    }
                })
                Button("RECTANGLE").id("componentId_rect").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLight("componentId_rect", shape: HighLightShape.RECTANGLE, round: 5.0, padding: 1.0)

                     }
                })

            }.margin(top: 10)
            Row() {
                Button("OVAL").id("componentId_oval").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLight("componentId_oval", shape: HighLightShape.OVAL, round: 0.0, padding: 0.0)
                    }
                })
            }.margin(top: 10)

            Row() {
                Text("guide_shape RectF")
            }.margin(top: 10)
            Row() {
                Button("CIRCLE").id("RectF_circle").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLight(RectF(left: 0.0, top: 200.0, right: 80.0, bottom: 300.0), shape: HighLightShape.CIRCLE, round: 1.0)
                    }
                })
                Button("ROUND_RECTANGLE").id("RectF_round").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLight(RectF(left: 120.0, top: 200.0, right: 200.0, bottom: 300.0), shape: HighLightShape.ROUND_RECTANGLE, round: 5.0)
                    }
                })
                Button("RECTANGLE").id("RectF_rect").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLight(RectF(left: 320.0, top: 200.0, right: 400.0, bottom: 300.0), shape: HighLightShape.RECTANGLE, round: 5.0)
                    }
                })

            }.margin(top: 10)
            Row() {
                Button("OVAL").id("RectF_oval").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLight(RectF(left: 0.0, top: 300.0, right: 80.0, bottom: 400.0), shape: HighLightShape.OVAL, round: 5.0)
                    }
                })
            }.margin(top: 10)

            //---- this.guidePage
            Row() {
                Text("addHighLightWithOptions RectF")
            }.margin(top: 10)
            Row() {
                Button("CIRCLE").id("RectF_circle_options").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLightWithOptions(RectF(left: 0.0, top: 400.0, right: 80.0, bottom: 500.0), shape: HighLightShape.CIRCLE, round: 1.0, options: this.options)
                    }
                })
                Button("ROUND_RECTANGLE").id("RectF_round_options").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLightWithOptions(RectF(left: 120.0, top: 400.0, right: 200.0, bottom: 500.0), shape: HighLightShape.ROUND_RECTANGLE, round: 5.0, options: this.options)
                    }
                })
                Button("RECTANGLE").id("RectF_rect_options").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLightWithOptions(RectF(left: 320.0, top: 400.0, right: 400.0, bottom: 500.0), shape: HighLightShape.RECTANGLE, round: 5.0, options: this.options)
                    }
                })

            }.margin(top: 10)
            Row() {
                Button("OVAL").id("RectF_oval_options").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLightWithOptions(RectF(left: 0.0, top: 500.0, right: 80.0, bottom: 600.0), shape: HighLightShape.OVAL, round: 5.0, options: this.options)
                    }
                })
            }.margin(top: 10)

            Row() {
                Text("addHighLightWithOptions componentId")
            }.margin(top: 10)
            Row() {
                Button("CIRCLE").id("componentId_circle_options").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLightWithOptions("componentId_circle_options", shape: HighLightShape.CIRCLE, round: 1.0, options: this.options)
                    }
                })
                Button("ROUND_RECTANGLE").id("componentId_round_options").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLightWithOptions("componentId_round_options", shape: HighLightShape.ROUND_RECTANGLE, round: 5.0, options: this.options)
                    }
                })
                Button("RECTANGLE").id("componentId_rect_options").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLightWithOptions("componentId_rect_options", shape: HighLightShape.RECTANGLE, round: 5.0, options: this.options)
                    }
                })

            }.margin(top: 10)
            Row() {
                Button("OVAL").id("componentId_oval_options").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLightWithOptions("componentId_oval_options", shape: HighLightShape.OVAL, round: 5.0, options: this.options)
                    }
                })
            }.margin(top: 10)

            Row() {
                Text("ComponentRectFUtil RectF")
            }.margin(top: 10)
            Row() {
                Button("CIRCLE").id("RectF_circle_options").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                        this.guidePage.addHighLightWithOptions(RectF(left: 100.0, top: 200.0, right: 80.0, bottom: 100.0), shape: HighLightShape.CIRCLE, round: 1.0, options: this.options)
                    }
                })


            }.margin(top: 10)







        }.alignItems(HorizontalAlign.Start).width(100.percent).height(40.percent)
    }

    @Builder
    private func indicator1() {
        Column() {
            Button("OK").id("indicator1_back").width(75.percent).onClick(
                {
                evt => if (let Some(controller) <- this.controller) {
                    controller.remove()
                }
            }).margin(top: 2.px)
        }.width(90.percent).height(5.percent).align(Alignment.TopStart)
            .position(x: 5.percent, y: 85.percent)
    }
}

