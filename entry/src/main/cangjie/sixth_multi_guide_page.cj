/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

class VisibleChangeListener <: OnGuideChangedListener {
    public func onShowed(controller: Controller) {
        Hilog.warn(0x0000, "HighLightGuide", "HighLightGuide onShowed")
    }
    public func onRemoved(controller: Controller) {
        Hilog.warn(0x0000, "HighLightGuide", "HighLightGuide onRemoved")
    }
}

class PageChangeListener <: OnPageChangedListener {
    public func onPageChanged(pageIndex: Int64) {
        PromptAction.showToast(message: "引导页切换：${pageIndex}")
    }
}

@Entry
@Component
class SixthMultiGuidePage {
    private var builder: ?HighLightGuideBuilder = Option<HighLightGuideBuilder>.None
    private var controller: ?Controller = Option<Controller>.None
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
    private var visibleChangeListener: OnGuideChangedListener = VisibleChangeListener()
    private var pageChangeListener: OnPageChangedListener = PageChangeListener()

    protected override func aboutToAppear() {
        this.builder = HighLightGuideBuilder()
        .setLabel("guide6")
        .alwaysShow(true) // 总是显示，调试时可以打开
        .setOnGuideChangedListener(this.visibleChangeListener)
        .setOnPageChangedListener(this.pageChangeListener)
        .addGuidePage(GuidePage.newInstance()
            .addHighLightWithOptions("Button1",options: HighLightOptionsBuilder().isFetchLocationEveryTime(true).build())
            .addHighLightWithOptions("Button2",options: HighLightOptionsBuilder().isFetchLocationEveryTime(true).build())
            .addHighLightWithOptions("PaddingTest",options: HighLightOptionsBuilder().isFetchLocationEveryTime(true).build())
            .setHighLightIndicator(this.FirstIndicator)
            .setEverywhereCancelable(false)
            .setEnterAnimation(this.enterAnimatorParam)
            .setExitAnimation(this.exitAnimatorParam))
        .addGuidePage(GuidePage.newInstance()
            .addHighLightWithOptions("PaddingTest", shape: HighLightShape.RECTANGLE, round: 10.0,padding: 20.0, options: HighLightOptionsBuilder()
                .isFetchLocationEveryTime(true).build())
            .setHighLightIndicator(this.SecondIndicator)
            .setEverywhereCancelable(false)
            .setBackgroundColor(0x9e4891ff)
            .setEnterAnimation(this.enterAnimatorParam)
            .setExitAnimation(this.exitAnimatorParam))
        .addGuidePage(GuidePage.newInstance()
            .addHighLightWithOptions("PaddingTest ",options: HighLightOptionsBuilder()
                .isFetchLocationEveryTime(true).build())
            .setHighLightIndicator(this.ThirdIndicator))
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
                        controllerParam: Controller =>
                        this.controller = controllerParam
                        this.controller.getOrThrow().show()
                    }
                )
            }.width(100.percent).height(100.percent)
        }.width(100.percent)
    }
    @Builder
    private func currentHLIndicator(){}

    @Builder
    private func HighLightComponent() {
        Column() {
            Column() {
                Button("Button1").fontColor(Color.BLACK).backgroundColor(0xcccccc).width(100.percent).margin(top: 40)
                .id("Button1")
                Button("Button2").fontColor(Color.BLACK).backgroundColor(0xcccccc).width(100.percent).margin(top: 10)
                .id("Button2")
            }.width(100.percent).height(90.percent).alignItems(HorizontalAlign.Start)

            Text("test padding").fontSize(20).alignSelf(ItemAlign.Center).id("PaddingTest")
        }.alignItems(HorizontalAlign.Center)
    }

    @Builder
    private func FirstIndicator() {
        Column() {
            Image(@r(app.media.icon)).id("more2").width(300.px).height(300.px).position(x: 35.percent, y: 30.percent)
                .onClick(
                {
                _ => if (let Some(controller) <- this.controller) {
                    controller.showPage(1)
                }
            })

            Button("首页").fontColor(Color.BLACK).backgroundColor(0xcccccc).width(100.percent).margin(top: 40).id(
                    "moreshouye").onClick({
                => Hilog.error(0,"","111111")
                    Router.back()
            })
        }.width(100.percent).height(100.percent).justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center)
    }

    @Builder
    private func SecondIndicator() {
        Column() {
            Text(
                "引导层可以任意布局，随意编辑，背景色也可以任意选择，但是建议选择有透明度的颜色,点击这里显示上一个引导页"
            ).textAlign(TextAlign.Center).id("showPreviewPage").fontColor(Color.RED).width(70.percent).onClick(
                {
                _ => if (let Some(controller) <- this.controller) {
                    controller.showPreviewPage()
                }
            })
            Image(@r(app.media.icon)).id("more3").width(100.px).height(100.px).margin(top: 50).onClick(
                {
                _ => if (let Some(controller) <- this.controller) {
                    controller.showPage(2)
                }
            })
            Text("比如这里来一张图片，点击这张图片才能消失当前引导页").textAlign(
                TextAlign.Center).fontColor(Color.RED).width(90.percent).margin(top: 10)
        }.width(100.percent).position(x: 0.px, y: 5.percent).alignItems(HorizontalAlign.Center)
    }

    @Builder
    private func ThirdIndicator() {
        Column() {
            Text("the last page").height(70.percent)
            Divider().height(2.px).backgroundColor(Color.GRAY)
            Button("OK").id("more4").width(75.percent).onClick(
                {
                => if (let Some(controller) <- this.controller) {
                    controller.showPage(0)
                }
            })
        }.width(90.percent).height(20.percent).align(Alignment.TopStart).backgroundColor(Color.WHITE).position(
            x: 5.percent, y: 200.px)
    }
}
