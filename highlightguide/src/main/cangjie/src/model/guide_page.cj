/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package highlightguide.model

import ohos.animator.*
import std.collection.{ArrayList}
import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*

public class GuidePage {
    // 是否点击任意位置切换到下一页，如果没有下一页，则移除
    private var everywhereCancelable: Bool = true
    // 引导页蒙版背景色
    private var backgroundColor: UInt32 = 0xb2000000
    // 引导页进入动画
    private var enterAnimation: ?AnimatorOptions = None
    // 引导页退出动画
    private var exitAnimation: ?AnimatorOptions = None
    // 高亮组件/区域集合
    private var highLights: ArrayList<HighLight> = ArrayList<HighLight>()
    // 高亮指示层
    private var highLightIndicator: ?(CustomView) -> ViewBuilder = None

    private init() {
    }

    /**
     * 创建引导页实例
     * @returns
     */
    public static func newInstance(): GuidePage {
        return GuidePage()
    }

    /**
     * 添加高亮显示组件，可设置高亮区域形状
     * @param componentId 组件id(整个应用唯一)
     * @param shape 高亮区域形状
     * @param round 圆角矩形的圆角弧度，只在shape为HighLightShape.ROUND_RECTANGLE时有效
     * @param padding 高亮区域边缘相对于组件实际区域的边距（该属性只针对高亮区域为组件时有效）
     * @returns 当前引导页
     */
    public func addHighLight(highLight: String, shape!: HighLightShape = HighLightShape.RECTANGLE,
        round!: Float64 = 0.0, padding!: Float64 = 0.0): GuidePage {
        let highLightInfo: HighLight = HighLightInfoOfComponent(highLight, shape, round: round, padding: padding)

        this.highLights.append(highLightInfo)
        return this
    }
    /**
     * 添加高亮显示组件/区域
     * @param highLight 高亮区域
     * @param shape 高亮区域形状
     * @param round 圆角矩形的圆角弧度，只在shape为HighLightShape.ROUND_RECTANGLE时有效
     * @param padding 高亮区域边缘相对于组件实际区域的边距（该属性只针对高亮区域为组件时有效）
     * @returns
     */
    public func addHighLight(rectF: RectF, shape!: HighLightShape = HighLightShape.RECTANGLE, round!: Float64 = 0.0,
        padding!: Float64 = 0.0): GuidePage {
        let highLightInfo: HighLight = HighLightInfoOfRectF(rectF, shape, round: round)

        this.highLights.append(highLightInfo)
        return this
    }

    /**
     * 添加带有额外参数的高亮组件
     * @param componentId 组件id（整个应用内唯一）
     * @param shape 高亮区域形状
     * @param round 圆角矩形的圆角弧度，只在shape为HighLightShape.ROUND_RECTANGLE时有效
     * @param padding 高亮区域边缘相对于组件实际区域的边距（该属性只针对高亮区域为组件时有效）
     * @param options 额外参数
     * @returns 当前引导页
     */
    public func addHighLightWithOptions(componentId: String, shape!: HighLightShape = HighLightShape.RECTANGLE,
        round!: Float64 = 0.0, padding!: Float64 = 0.0, options!: ?HighLightOptions = Option<HighLightOptions>.None): GuidePage {
        let highLightInfo = HighLightInfoOfComponent(componentId, shape, round: round, padding: padding)

        if (let Some(options) <- options) {
            highLightInfo.setOptions(options)
        }

        this.highLights.append(highLightInfo)
        return this
    }

    /**
     * 添加带有额外参数的高亮区域
     * @param rectF 高亮区域
     * @param shape 高亮区域形状
     * @param round 圆角矩形的圆角弧度，只在shape为HighLightShape.ROUND_RECTANGLE时有效
     * @param options 额外参数
     * @returns 当前引导页
     */
    public func addHighLightWithOptions(rectF: RectF, shape!: HighLightShape = HighLightShape.RECTANGLE,
        round!: Float64 = 0.0, options!: ?HighLightOptions = Option<HighLightOptions>.None): GuidePage {
        let highLightInfo = HighLightInfoOfRectF(rectF, shape, round: round)
        if (let Some(options) <- options) {
            highLightInfo.setOptions(options)
        }
        this.highLights.append(highLightInfo)
        return this
    }

    /**
     * 设置引导页的背景色
     * @param backgroundColor 背景色，默认：#b2000000
     * @returns 当前引导页
     */
    public func setBackgroundColor(backgroundColor: UInt32): GuidePage {
        this.backgroundColor = backgroundColor
        return this
    }

    /**
     * 获取引导页蒙版背景色
     * @returns 引导页蒙版背景色
     */
    public func getBackgroundColor(): UInt32 {
        return this.backgroundColor
    }

    /**
     * 设置引导页进入动画
     * @param enterAnimation 引导页进入动画
     * @returns 当前引导页
     */
    public func setEnterAnimation(enterAnimation: ?AnimatorOptions): GuidePage {
        this.enterAnimation = enterAnimation
        return this
    }

    /**
     * 获取引导页进入动画
     * @returns 引导页进入动画
     */
    public func getEnterAnimation(): ?AnimatorOptions {
        return this.enterAnimation
    }

    /**
     * 设置引导页退出动画
     * @param exitAnimation 引导页的退出动画
     * @returns 当前引导页
     */
    public func setExitAnimation(exitAnimation: ?AnimatorOptions): GuidePage {
        this.exitAnimation = exitAnimation
        return this
    }

    /**
     * 获取引导页退出动画
     * @returns 引导页退出动画
     */
    public func getExitAnimation(): ?AnimatorOptions {
        return this.exitAnimation
    }

    /**
     * 设置当前引导页是否支持点击任意位置切换下一页或移除
     * @param everywhereCancelable 是否支持点击任意位置切换下一页或移除
     * @returns 当前引导页
     */
    public func setEverywhereCancelable(everywhereCancelable: Bool): GuidePage {
        this.everywhereCancelable = everywhereCancelable
        return this
    }

    /**
     * 获取当前引导页是否支持点击任意位置切换下一页或移除
     * @returns 是否支持点击任意位置切换下一页或移除
     */
    public func isEverywhereCancelable(): Bool {
        return this.everywhereCancelable
    }

    /**
     * 获取当前引导页是否有高亮区域
     * @returns 当前引导页是否有高亮区域
     */
    public func isEmpty(): Bool {
        return (this.highLights.size == 0)
    }

    /**
     * 获取当前引导页中所有高亮对象
     * @returns 高亮区域对象集合
     */
    public func getHighLights(): ArrayList<HighLight> {
        return this.highLights
    }

    /**
     * 设置当前引导页的引导层
     * @param indicator 引导层插槽，对应@Builder注解修饰的布局
     * @returns 引导层布局
     */
    public func setHighLightIndicator(indicator: ?(CustomView) -> ViewBuilder): GuidePage {
        this.highLightIndicator = indicator
        return this
    }

    /**
     * 获取当前引导页的引导层
     * @returns 引导层布局
     */
    public func getHighLightIndicator(): ?(CustomView) -> ViewBuilder {
        return this.highLightIndicator
    }
}
