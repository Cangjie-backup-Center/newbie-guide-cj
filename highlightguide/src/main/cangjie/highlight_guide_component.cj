/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package highlightguide

import highlightguide.model.ComponentRectFUtil
import highlightguide.model.ObservedPageIndex
import highlightguide.model.ObservedMaskVisibleState
import highlightguide.model.HighLightShape
import highlightguide.model.HighLightOptions
import highlightguide.model.GuidePage
import highlightguide.model.OnHighLightDrewListener
import highlightguide.model.OnClickListener
import highlightguide.model.HighLight
import highlightguide.core.HighLightGuideBuilder
import highlightguide.model.RectF
import highlightguide.core.Controller
import ohos.animator.*
import ohos.hilog.*
import std.time.*
import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import std.math.*
import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.ability.*

@Component
public class HighLightGuideComponent {
    // 限制引导页组件的蒙版覆盖的UI组件，同时根据该组件限制引导页组件的size
    @BuilderParam
    var highLightContainer: () -> Unit
    // 每个引导页中的引导层布局，可不设置
    @BuilderParam
    var currentHLIndicator: () -> Unit
    // 引导页的通用配置类，需要非空
    var builder: ?HighLightGuideBuilder = None
    // 通知应用引导页组件即将显示到UI布局上，通知用户获取引导页布局的Controller控制器
    var onReady: (controller: Controller) -> Unit = {controller =>}
    var globalContext: ?AbilityContext = Option<AbilityContext>.None
    /* ----------------------------------------------------------------------------------------------------------------- */
    // 引导页组件动画的预制参数：当前仅支持透明度
    @State
    var canvasOp: Float64 = 0.0
    // 引导页绘制相关
    private var renderingSetting: RenderingContextSettings = RenderingContextSettings(antialias: true)
    private var context2d: CanvasRenderingContext2D = CanvasRenderingContext2D(this.renderingSetting)
    // 引导页组件的控制器
    private var controller: ?Controller = None
    // 指示Canvas画布是否准备好
    private var canvasAlready: Bool = false
    // 组件进入及退出动画
    private var enterAnimationResult: ?AnimatorResult = None
    private var exitAnimationResult: ?AnimatorResult = None
    // 时间戳，用于构成引导页组件根布局的全局唯一id
    private var timestampForId: Int64 = DateTime.now().nanosecond
    // 显示引导页的次数，用于切换更新引导页的引导层布局
    @State
    var showIndicatorCount: Int64 = -1
    // 是否显示蒙版引导层
    @State
    var isShowGuideMask: Bool = false
    // 监听mask变化
    @State
    @Watch[maskVisibleStateChange]
    var maskVisibleStateConfig: ObservedMaskVisibleState = ObservedMaskVisibleState(globalShowGuideMask: false)

    func maskVisibleStateChange() {
        // 退出动画正在执行，不能直接控制蒙版层消失，需要等动画完成
        if (this.exitAnimationResult.isSome()) {
            return
        }
        if (let Some(controller) <- this.controller) {
            let observedStateObj: ?ObservedMaskVisibleState = controller.getObservedMaskVisibleState()
            if (let Some(observedStateObj) <- observedStateObj) {
                let newMaskVisibleState = observedStateObj.isShowGuideMask()
                Hilog.info(0x0000, "HighLightGuide",
                    "change component mask visible state, current: ${this.isShowGuideMask} changeTo: ${newMaskVisibleState}"
                )
                // 更新UI，控制蒙版组件是否显示/移除
                this.isShowGuideMask = newMaskVisibleState
            }
        }
    }

    @State
    var currentPageIndex: Int64 = -1
    @State
    @Watch[pageIndexChange]
    var pageIndexConfig: ObservedPageIndex = ObservedPageIndex(globalCurrentPageIndex: -1)

    func pageIndexChange(): Unit {
        if (this.controller.isNone() || this.builder.isNone()) {
            return
        }
        if (this.enterAnimationResult.isSome() || this.exitAnimationResult.isSome()) {
            Hilog.info(0x0000, "HighLightGuide", "change component page index, animation is running, return.")
            return
        }

        var isShowMask: Bool = false
        let observedSateObj: ?ObservedMaskVisibleState = this.controller().getObservedMaskVisibleState()
        if (let Some(observedSateObj) <- observedSateObj) {
            isShowMask = observedSateObj.isShowGuideMask()
        }
        var newPageIndex: Int64 = -1
        let observedPageIndexObj: ObservedPageIndex = this.controller().getObservedPageIndex()
        newPageIndex = observedPageIndexObj.getCurrentPageIndex()

        let currentPageIndex = this.currentPageIndex

        // 首次显示引导页，动画在Canvas的onReady回调完成
        if (!this.canvasAlready || currentPageIndex == -1) {
            this.currentPageIndex = newPageIndex
            this.currentPage = this.builder().guidePages.get(newPageIndex)
            return
        }

        // 引导页退出动画及引导页透明度设置
        this.guidePageAnimation(isShowMask, newPageIndex)
    }
    /**
     * 引导页退出动画及透明度设置
     * @param isShowMask 是否显示引导页蒙版
     * @param newPageIndex 引导页页数
     */
    private func guidePageAnimation(isShowMask: Bool, newPageIndex: Int64): Unit {
        if (this.currentPage.isSome() && this.currentPage().getExitAnimation().isSome() && isShowMask) {
            Hilog.info(0x0000, "HighLightGuide",
                "change component page index, current page has animation, should be play.")
            if (let Some(controller) <- this.controller) {
                controller.onAnimationRunning(true)
            }
            this.exitAnimationResult = AnimatorResult(this.currentPage().getExitAnimation()())
            if (let Some(exitAnimationResult) <- this.exitAnimationResult) {
                exitAnimationResult.onframe = {
                    value => this.canvasOp = value
                }
                exitAnimationResult.onfinish = {
                    =>
                    if (let Some(controller) <- this.controller) {
                        controller.onAnimationRunning(false)
                    }

                    // newPageIndex为-1，表示移除引导页蒙版了，可以不用管透明度
                    if (newPageIndex == -1) {
                        this.exitAnimationResult = None
                        this.isShowGuideMask = false
                        return
                    }
                    if (this.builder.isNone()) {
                        return
                    }
                    if (newPageIndex < this.builder().guidePages.size) {
                        let nextPage = this.builder().guidePages[newPageIndex]
                        let nextPageAnimation: ?AnimatorOptions = nextPage.getEnterAnimation()
                        if (let Some(nextPageAnimation) <- nextPageAnimation) {
                            if (this.canvasOp != (nextPageAnimation.begin)) {
                                this.canvasOp = nextPageAnimation.begin
                            }
                        } else {
                            this.canvasOp = 1.0
                        }
                    } else {
                        if (this.currentPage.isSome() && this.currentPage().getExitAnimation().isSome()) {
                            let firstPageAnimation: ?AnimatorOptions = this.builder().guidePages[0].getEnterAnimation()
                            if (let Some(firstPageAnimation) <- firstPageAnimation) {
                                this.canvasOp = firstPageAnimation.begin
                            }
                        }
                    }

                    this.currentPageIndex = newPageIndex
                    this.currentPage = this.builder().guidePages[newPageIndex]
                    this.exitAnimationResult = None
                }
                exitAnimationResult.play()
            }
        } else {

            // 没有动画时的透明度设置
            this.pageWithoutAnimation(newPageIndex)
        }
    }

    /**
     * 没有动画时的透明度设置
     * @param newPageIndex 即将显示的引导的index
     */
    private func pageWithoutAnimation(newPageIndex: Int64): Unit {
        if (this.builder.isNone()) {
            return
        }
        if (newPageIndex != -1 && newPageIndex < this.builder().guidePages.size) {
            let nextPage = this.builder().guidePages[newPageIndex]
            let nextPageAnimation: ?AnimatorOptions = nextPage.getEnterAnimation()
            if (let Some(nextPageAnimation) <- nextPageAnimation) {
                if (newPageIndex != 0) {
                    this.canvasOp = nextPageAnimation.begin
                }
            } else {
                this.canvasOp = 1.0
            }
            this.currentPageIndex = newPageIndex
            this.currentPage = this.builder().guidePages[this.currentPageIndex]
        } else {

            // 最后一个引导页没有退出动画，就需要将参数保持为第一个页面额状态一样，否则会发生闪烁
            if (this.currentPage.isSome() && this.currentPage().getExitAnimation().isNone()) {
                let exitAnimation: ?AnimatorOptions = this.currentPage().getExitAnimation()
                if (exitAnimation.isNone()) {
                    let firstPageAnimation: ?AnimatorOptions = this.builder().guidePages[0].getEnterAnimation()
                    if (let Some(firstPageAnimation) <- firstPageAnimation) {
                        this.canvasOp = firstPageAnimation.begin
                    }
                }
            } else if (this.currentPage.isNone()) {
                this.canvasOp = 0.0
            }
        }
    }

    @State
    @Watch[changeCurrentMask]
    var currentPage: ?GuidePage = Option<GuidePage>.None

    func changeCurrentMask(): Unit {

        // 引导页显示次数的计数变量
        this.showIndicatorCount = this.showIndicatorCount + 1
        Hilog.info(0x0000, "HighLightGuide",
            "change component mask and high light, current page index:  ${this.currentPageIndex}")
        if (this.currentPageIndex == -1 || this.builder.isNone() || this.currentPageIndex >= this.builder().guidePages.
            size) {
            return
        }

        // 更新引导页的引导层
        let highLightIndicator = this.builder().guidePages[this.currentPageIndex].getHighLightIndicator()
        if (let Some(highLightIndicator) <- highLightIndicator) {
            this.currentHLIndicator = highLightIndicator
        }

        if (this.canvasAlready && this.isShowGuideMask && this.controller.isSome() && this.controller().isShowing()) {
            if (this.currentPage.isNone()) {
                return
            }

            // 开始绘制蒙版及高亮显示区域
            this.drawMask(this.context2d, this.currentPage)

            if (this.currentPage.isSome() && this.currentPage().getEnterAnimation().isSome()) {
                Hilog.info(0x0000, "HighLightGuide",
                    "change component mask and high light, play enter animation.")
                this.controller().onAnimationRunning(true)
                this.enterAnimationResult = AnimatorResult(this.currentPage().getEnterAnimation()())
                if (let Some(enterAnimationResult) <- this.enterAnimationResult) {
                    enterAnimationResult.onframe = {
                        value => this.canvasOp = value
                    }
                    enterAnimationResult.onfinish = {
                        =>
                        Hilog.info(0x0000, "HighLightGuide",
                            "change component mask and high light, enter animation finished.")
                        this.enterAnimationResult = None
                        if (let Some(controller) <- this.controller) {
                            controller.onAnimationRunning(false)
                        }
                    }
                    enterAnimationResult.play()
                }
            }
        }
    }

    protected override func aboutToAppear() {
        Hilog.info(0x0000, "HighLightGuide", "The component will appear: aboutToAppear.")

        // 创建builder，保证组件不崩溃，但是没办法控制引导页组件
        if (this.builder.isNone()) {
            this.builder = HighLightGuideBuilder()
        }

        // 创建引导页的Controller控制器
        if (let Some(globalContext) <- globalContext) {
            this.controller = Controller(globalContext, this.builder(), this.maskVisibleStateConfig,
                this.pageIndexConfig)

            // 为应用提供Controller控制类
            this.onReady(this.controller())

            // 更新默认的引导层显示状态
            this.isShowGuideMask = this.maskVisibleStateConfig.isShowGuideMask()
        } else {
            throw Exception("Unable to obtain context!")
        }
    }

    protected override func aboutToDisappear() {
        Hilog.info(0x0000, "HighLightGuide", "The component will appear: aboutToDisAppear.")

        // 清空数据，不能在此回调中更新@State修饰的数据
        this.builder = None
        this.currentPageIndex = -1
        this.controller = None
        this.guideMaskDisAppear()
    }
    func build() {
        Column() {
            Stack() {
                // 基础容器布局
                Column() {
                    this.highLightContainer()
                }.id("__HighLightGuideComponentContainer__${this.timestampForId}").width(100.percent).height(
                    100.percent)

                // 蒙版布局
                if (this.isShowGuideMask) {
                    Stack(Alignment.TopStart) {
                        Canvas(this.context2d).onReady(
                            {
                                =>
                                this.canvasAlready = true

                                // 绘制第一个引导页
                                this.drawMask(this.context2d, this.currentPage)

                                this.firstPageAnimation()
                            }
                        ).width(100.percent).height(100.percent)

                        Column() {
                            if (this.showIndicatorCount % 2 == 0) {
                                this.currentHLIndicator()
                            } else {
                                this.currentHLIndicator()
                            }
                        }
                    }.width(100.percent).height(100.percent).opacity(this.canvasOp).onClick(
                        {
                            event: ClickEvent =>
                            Hilog.info(0x0000, "HighLightGuide", "mask component: click container.")

                            this.guideMaskClick(event)
                        }
                    ).onAppear(
                        {
                            =>
                            Hilog.info(0x0000, "HighLightGuide", "mask component: onAppear.")
                            if (let Some(builder) <- this.builder) {
                                if (builder.guidePages.get(0).isSome() &&
                                    builder.guidePages[0].getEnterAnimation().isSome()) {
                                    let guideEnterAnimation: ?AnimatorOptions = builder.guidePages[0].getEnterAnimation(
                                    )
                                    if (let Some(guideEnterAnimation) <- guideEnterAnimation) {
                                        this.canvasOp = guideEnterAnimation.begin // 透明度需要与进入动画初始值同步
                                    }
                                } else {
                                    this.canvasOp = 1.0 // 设置组件的透明度为1，用于退出时有渐出动画，再次进入时没有渐进动画导致的蒙版不显示
                                }
                            }
                        }
                    ).onDisAppear(
                        {
                            =>
                            Hilog.info(0x0000, "HighLightGuide", "mask component: onDisAppear.")
                            if (let Some(controller) <- this.controller) {
                                controller.onGuideDisAppear()
                            }
                            this.guideMaskDisAppear()
                        }
                    )
                }
            }.width(100.percent)
        }.height(100.percent)
    }

    /**
     * 第一个页面的进入动画
     */
    private func firstPageAnimation(): Unit {
        if (this.currentPage.isSome() && this.currentPage().getEnterAnimation().isSome() &&
            this.exitAnimationResult.isNone()) {
            Hilog.info(0x0000, "HighLightGuide", "canvas onReady, play first page's enter animation.")
            if (let Some(controller) <- this.controller) {
                controller.onAnimationRunning(true)
            }
            this.enterAnimationResult = AnimatorResult(this.currentPage().getEnterAnimation()())
            if (let Some(enterAnimationResult) <- this.enterAnimationResult) {
                enterAnimationResult.onframe = {
                    value => this.canvasOp = value
                }
                enterAnimationResult.onfinish = {
                    =>
                    Hilog.info(0x0000, "HighLightGuide",
                        "canvas onReady, play first page's enter animation finished.")
                    if (let Some(controller) <- this.controller) {
                        controller.onAnimationRunning(false)
                        controller.onGuideAppear()
                    }
                    this.enterAnimationResult = None
                }
                enterAnimationResult.play()
            }
        } else {
            if (let Some(controller) <- this.controller) {
                controller.onGuideAppear()
            }
        }
    }

    /**
     * 高亮区域/蒙版的点击事件
     */
    private func guideMaskClick(event: ClickEvent): Unit {
        if (this.enterAnimationResult.isSome()) {
            return
        }
        if (let Some(exitAnimationResult) <- this.exitAnimationResult) {
            exitAnimationResult.cancel()
            exitAnimationResult.play()
            return
        }
        if (this.currentPage.isSome() && this.controller.isSome() && this.builder.isSome() &&
            this.currentPage().isEverywhereCancelable()) {

            // 设置了点击任意位置可展示下一引导页/移除引导页，优先识别此事件
            if (this.currentPageIndex + 1 >= this.builder().guidePages.size) {
                this.controller().remove()
            } else {
                this.controller().showPage(this.currentPageIndex + 1)
            }
            return
        }
        // 高亮区域的点击事件
        if(this.currentPage.isSome()) {
            this.highLightEvent(this.currentPage, true, event, Option<CanvasRenderingContext2D>.None)
        }
    }

    /**
     * 组件蒙版移除
     */
    private func guideMaskDisAppear(): Unit {
        this.canvasAlready = false
        this.currentHLIndicator = this.currentHLIndicatorNull
        if (let Some(exitAnimationResult) <- this.exitAnimationResult) {
            exitAnimationResult.cancel()
            this.exitAnimationResult = Option<AnimatorResult>.None
        }
        if (let Some(enterAnimationResult) <- this.enterAnimationResult) {
            enterAnimationResult.cancel()
            this.enterAnimationResult = Option<AnimatorResult>.None
        }
    }
    @Builder
    private func currentHLIndicatorNull(){}

    /**
     * 高亮区域的事件：包含点击事件，绘制高亮区域
     * @param guidePage 当前引导页
     * @param isClickEvent 是否为点击事件触发
     * @param event 点击事件
     * @param context2d 绘制上下文
     */
    private func highLightEvent(guidePage: ?GuidePage, isClickEvent: Bool, event: ?ClickEvent,
        context2d: ?CanvasRenderingContext2D): Unit {
        if (guidePage.isNone()) {
            Hilog.info(0x0000, "HighLightGuide", "high light event: The guide page is empty, please remove.")
            return
        }
        let highLightInfoArray = guidePage().getHighLights()
        Hilog.info(0x0000, "HighLightGuide", "highLightInfoArray---${highLightInfoArray.size}")
        for (i in 0..highLightInfoArray.size) {
            let highLightInfo: ?HighLight = highLightInfoArray.get(i)
            if (highLightInfo.isNone()) {
                Hilog.info(0x0000, "HighLightGuide",
                    "high light event: The guide page does not have high light component.")
                continue
            }
            var highLightRect: ?RectF = Option<RectF>.None

            let highLightType: String = highLightInfo().isComponentHighLightId()
            if (highLightType is String && highLightType != "") {
                highLightRect = highLightInfo().getRectF(
                    "__HighLightGuideComponentContainer__${this.timestampForId}",
                    highLightType
                )
            } else {
                highLightRect = highLightInfo().getRectF("", "")
            }

            if (highLightRect.isNone()) {
                continue
            }
            if (isClickEvent && event.isSome()) {
                let isPointInHighLight = ComponentRectFUtil.pointInRectF(event().x, event().y, highLightRect())
                if (isPointInHighLight) {
                    let highLightOptions: ?HighLightOptions = highLightInfo().getOptions()
                    if (let Some(highLightOptions) <- highLightOptions) {
                        let clickListener: ?OnClickListener = highLightOptions.onClickListener
                        if (let Some(clickListener) <- clickListener) {
                            clickListener.onClick()
                        }
                    }
                }
            } else {
                if (let Some(context2d) <- context2d) {

                    // 如果设置了重绘图形，优先使用重绘的图形，不会绘制默认的高亮图形
                    let highLightOptions: ?HighLightOptions = highLightInfo().getOptions()
                    if (let Some(highLightOptions) <- highLightOptions) {
                        let redrawListener: ?OnHighLightDrewListener = highLightOptions.onHighLightDrewListener
                        if (let Some(redrawListener) <- redrawListener) {
                            redrawListener.onHighLightDrew(context2d, highLightRect())
                        } else {
                            this.drawShape(context2d, highLightInfo(), highLightRect())
                        }
                    } else {

                        // 绘制内置高亮区域图形
                        this.drawShape(context2d, highLightInfo(), highLightRect())
                    }
                }
            }
        }
    }

    /**
     * 绘制蒙版
     * @param context2d 画布操作上下文
     * @param pageInfo 当前引导页信息
     */
    private func drawMask(context2d: CanvasRenderingContext2D, pageInfo: ?GuidePage): Unit {
        if (pageInfo.isNone() || !this.canvasAlready) {
            Hilog.info(0x0000, "HighLightGuide",
                "canvas draw mask return, guide info is null or canvas not ready.")
            return
        }
        //UI 未支持 todo
        context2d.clearRect(0, 0, 400, 1024 /*context2d.width, context2d.height*/)
        let maskColor: UInt32 = pageInfo().getBackgroundColor()

        // 绘制全屏蒙版
        context2d.fillStyle(maskColor)
        // todo
        context2d.fillRect(0, 0, 400, 1024 /*context2d.width, context2d.height*/ )
        context2d.globalCompositeOperation(DestinationOut)
        context2d.fillStyle(0xff0000)
        // 高亮区域的绘制高亮图形事件
        this.highLightEvent(pageInfo, false, Option<ClickEvent>.None, context2d)

        // 还原混合模式：叠加绘制
        context2d.globalCompositeOperation(SourceOver)
    }

    /**
     * 按形状绘制高亮显示区域
     * @param context2d 画布操作上下文
     * @param highLightInfo 高亮组件的信息
     * @param highLightRect 高亮组件的矩形区域
     */
    private func drawShape(context2d: CanvasRenderingContext2D, highLightInfo: HighLight, highLightRect: RectF): Unit {
        match (highLightInfo.getShape()) {

            // 圆形高亮
            case HighLightShape.CIRCLE =>
                context2d.beginPath()
                context2d.moveTo(highLightRect.getCenterX(), highLightRect.getCenterY())
                let radius = highLightInfo.getRadius("__HighLightGuideComponentContainer__${this.timestampForId}")
                context2d.arc(highLightRect.getCenterX(), highLightRect.getCenterY(), radius, 0.0, 360.0,
                    anticlockwise: false)
                context2d.closePath()
                context2d.fill()

            // 椭圆高亮
            case HighLightShape.OVAL =>
                context2d.beginPath()
                context2d.moveTo(highLightRect.getCenterX(), highLightRect.getCenterY())
                context2d.ellipse(highLightRect.getCenterX(), highLightRect.getCenterY(), highLightRect.getWidth() / 2.0,
                    highLightRect.getHeight() / 2.0, 0.0, Float64.getPI() * 0.0, Float64.getPI() * 2.0, anticlockwise: false)
                context2d.closePath()
                context2d.fill()

            // 圆角矩形
            case HighLightShape.ROUND_RECTANGLE =>
                var round = highLightInfo.getRound()
                let minLength = min(highLightRect.getWidth(), highLightRect.getHeight())
                if (round > minLength / 2.0) {
                    round = minLength / 2.0
                }
                if (round < 0.0) {
                    round = 0.0
                }
                context2d.beginPath()
                context2d.moveTo(highLightRect.left + round, highLightRect.top)
                context2d.lineTo(highLightRect.right - round, highLightRect.top)
                context2d.arc(highLightRect.right - round, highLightRect.top + round, round, 3.0 / 2.0 * Float64.getPI(), 0.0
                )
                context2d.lineTo(highLightRect.right, highLightRect.bottom - round)
                context2d.arc(highLightRect.right - round, highLightRect.bottom - round, round, 0.0, Float64.getPI() / 2.0)
                context2d.lineTo(highLightRect.left + round, highLightRect.bottom)
                context2d.arc(highLightRect.left + round, highLightRect.bottom - round, round, Float64.getPI() / 2.0,
                    Float64.getPI())
                context2d.lineTo(highLightRect.left, highLightRect.top + round)
                context2d.arc(highLightRect.left + round, highLightRect.top + round, round, Float64.getPI(),
                    3.0 / 2.0 * Float64.getPI())
                context2d.closePath()
                context2d.fill()

            // 矩形高亮
            case HighLightShape.RECTANGLE => context2d.fillRect(highLightRect.left, highLightRect.top,
                highLightRect.getWidth(), highLightRect.getHeight())
            case _ => context2d.fillRect(highLightRect.left, highLightRect.top, highLightRect.getWidth(),
                highLightRect.getHeight())
        }
        Hilog.info(0x0000, "HighLightGuide", "canvas draw shape end.")
    }
}

extend<T> Option<T> {
    operator func ()(): T {
        this.getOrThrow()
    }
}

