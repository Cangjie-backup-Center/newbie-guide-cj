/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package highlightguide.model

import std.math.*
import ohos.hilog.*

public class HighLightInfoOfComponent <: HighLight {
    private var rectF: ?RectF = None
    private var componentId: String = ""
    private var shape: HighLightShape = HighLightShape.RECTANGLE
    private var round: Float64 = 0.0
    private var padding: Float64 = 0.0
    private var options: ?HighLightOptions = None

    init(componentId: String, shape: HighLightShape, round!: Float64 = 0.0, padding!: Float64 = 0.0) {
        this.componentId = componentId
        this.shape = shape
        this.round = if(round < 0.0) { 0.0 } else { round }
        this.padding = if(padding < 0.0) { 0.0 } else { padding }
    }

    /**
     * 设置高亮区域的额外配置
     * @param options 额外配置
     */
    public func setOptions(options: HighLightOptions): Unit {
        this.options = options
    }

    /**
     * 获取高亮区域的额外配置
     */
    public func getOptions(): ?HighLightOptions {
        return this.options
    }

    /**
     * 获取圆角矩形的圆角弧度，仅当shape = HighLightSh ape.ROUND_RECTANGLE 时调用此方法
     * @returns 圆角矩形的圆角弧度
     */
    public func getRound(): Float64 {
        return this.round
    }

    /**
     * 获取圆形的半径，仅当shape = HighLightShape.CIRCLE时调用此方法获取半径
     * @param parentId 父布局id： __HighLightGuideComponentContainer__ + 组件创建时的时间戳，id需要整个应用内唯一
     * @returns 返回圆的半径
     */
    public func getRadius(parentId: String): Float64 {
        if (parentId == "" || this.componentId == "") {
            return 0.0
        }

        let rect = ComponentRectFUtil.getComponentRectF(parentId, this.componentId)
        if (rect.isNone()) {
            return 0.0
        }
        return max(rect().getWidth() / 2.0, rect().getHeight() / 2.0) + this.padding
    }

    /**
     * 获取高亮图形的区域坐标，组件要求必传id,rectF区域需要为相对于父组件的相对坐标，坐标值需要转换为vp,不能直接为px
     * @param parentId 高亮区域为组件时，必传，父组件id:__HighLightGuideComponentContainer__ + 组件创建时的时间戳，id需要整个应用内唯一
     * @param componentId 高亮区域为组件时，必传，组件id需要整个应用内唯一
     * @returns 返回高亮区域的坐标，单位为vp
     */
    public func getRectF(parentId: String, componentId: String): ?RectF {
        if (parentId == "" || componentId == "") {
            return None
        }
        if (this.rectF.isNone()) {
            this.rectF = this.fetchLocation(parentId, componentId)
        } else if (this.options.isSome() && this.options().fetchLocationEveryTime) {
            this.rectF = this.fetchLocation(parentId, componentId)
        }
        return this.rectF
    }

    /**
     * 更新组件坐标
     * @param parentId 父布局id
     * @param componentId 组件id
     * @returns 高亮区域的坐标
     */
    private func fetchLocation(parentId: String, componentId: String): ?RectF {
        let originLocation = ComponentRectFUtil.getComponentRectF(parentId, componentId)
        if (originLocation.isNone()) {
            return None
        }

        let left = originLocation().left - this.padding
        let top = originLocation().top - this.padding
        let right = originLocation().right + this.padding
        let bottom = originLocation().bottom + this.padding
        return RectF(left, top: top, right: right, bottom: bottom)
    }

    /**
     * 获取高亮区域的图形类型
     */
    public func getShape() {
        return this.shape
    }

    /**
     * 高亮区域的类型
     * @returns 返回组件id 即高亮区域为组件类型，否则为指定的高亮区域
     */
    public func isComponentHighLightId(): String {
        return this.componentId
    }

    public func isComponentHighLight(): Bool {
        return false
    }
}
