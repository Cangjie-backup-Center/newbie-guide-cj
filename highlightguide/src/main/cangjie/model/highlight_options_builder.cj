/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package highlightguide.model

public class HighLightOptionsBuilder {
    private var options: HighLightOptions

    public init() {
        this.options = HighLightOptions()
    }

    /**
     * 高亮点击事件
     * @param listener 点击事件回调
     * @returns 额外配置构建类
     */
    public func setOnClickListener(listener: ?OnClickListener): HighLightOptionsBuilder {
        this.options.onClickListener = listener
        return this
    }

    /**
     * 为高亮区域添加重绘监听
     * @param listener 重绘高亮区域图形的监听
     * @returns 额外配置构建类
     */
    public func setOnHighLightDrewListener(listener: ?OnHighLightDrewListener): HighLightOptionsBuilder {
        this.options.onHighLightDrewListener = listener
        return this
    }

    /**
     * 是否每次显示引导页都重新获取组件坐标
     * @param isFetchLocation 是否每次显示引导页都重新获取组件坐标
     * @returns 额外配置构建类
     */
    public func isFetchLocationEveryTime(isFetchLocation: Bool): HighLightOptionsBuilder {
        this.options.fetchLocationEveryTime = isFetchLocation
        return this
    }

    /**
     * 获取高亮区域的额外配置项
     * @returns
     */
    public func build(): HighLightOptions {
        return this.options
    }
}
