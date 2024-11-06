/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package highlightguide.core

import highlightguide.model.GuidePage
import highlightguide.model.OnPageChangedListener
import std.collection.ArrayList

public class HighLightGuideBuilder {
    // 标签名称
    var label: String = ""
    // 是否总显示引导页
    var alwaysShowGuide: Bool = false
    // 设置引导页显示次数
    var showCounts: Int64 = 1
    // 引导页页面集合
    public var guidePages: ArrayList<GuidePage> = ArrayList<GuidePage>()
    // 页面显示状态变化监听
    var visibleStateChangeListener: ?OnGuideChangedListener = None
    // 页面页数切换监听
    var pageChangedListener: ?OnPageChangedListener = None

    /**
     * 设置引导页名称，必须设置，用于存储引导页显示次数
     * @param label 引导页标签名称
     * @returns 引导页组件的配置项
     */
    public func setLabel(label: String): HighLightGuideBuilder {
        this.label = label
        return this
    }
    public func getLabel(): String {
        return this.label
    }

    /**
     * 设置引导页的显示次数
     * @param count 显示次数
     * @returns 引导页组件的配置项
     */
    public func setShowCounts(count: Int64): HighLightGuideBuilder {
        this.showCounts = count
        return this
    }

    /**
     * 是否总是显示引导页，即是否无限次的显示
     * 默认为false，如果设置为true，{HighLightGuideBuilder#setShowCounts}将失效
     * @param isAlways 永久显示
     * @returns 引导页组件的配置项
     */
    public func alwaysShow(isAlways: Bool): HighLightGuideBuilder {
        this.alwaysShowGuide = isAlways
        return this
    }

    /**
     * 添加引导页
     * @param page 引导页对象
     * @returns 引导页组件的配置项
     */
    public func addGuidePage(page: GuidePage): HighLightGuideBuilder {
        this.guidePages.append(page)
        return this
    }

    /**
     * 添加引导页组件的可见状态监听
     * @param listener 状态监听器
     * @returns 引导页组件的配置项
     */
    public func setOnGuideChangedListener(listener: ?OnGuideChangedListener): HighLightGuideBuilder {
        this.visibleStateChangeListener = listener
        return this
    }

    /**
     * 添加页面切换监听器
     * @param listener 页面切换监听器
     * @returns 引导页组件的配置项
     */
    public func setOnPageChangedListener(listener: ?OnPageChangedListener): HighLightGuideBuilder {
        this.pageChangedListener = listener
        return this
    }
}
