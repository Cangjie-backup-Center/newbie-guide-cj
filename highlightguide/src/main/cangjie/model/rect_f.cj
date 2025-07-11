/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package highlightguide.model
import ohos.hilog.*

public class RectF {
    public var left: Float64 = 0.0
    public var top: Float64 = 0.0
    public var right: Float64 = 0.0
    public var bottom: Float64 = 0.0

    public init(left!: Float64 = 0.0, top!: Float64 = 0.0, right!: Float64 = 0.0, bottom!: Float64 = 0.0) {
        this.check(left, top, right, bottom)
    }

    public init(left: RectF) {
        this.createByRectF(left)
    }

    /**
     * 通过rectF对象创建rectF
     * @param rectF 对象
     * @returns
     */
    private func createByRectF(rectF: RectF): RectF {
        this.check(rectF.left, rectF.top, rectF.right, rectF.bottom)
        this.left = rectF.left
        this.top = rectF.top
        this.right = rectF.right
        this.bottom = rectF.bottom
        return this
    }

    /**
     * 获取矩形中心点X轴坐标
     * @returns x坐标
     */
    public func getCenterX(): Float64 {
        this.check(this.left, this.top, this.right, this.bottom)
        return this.left + (this.right - this.left) / 2.0
    }

    /**
     * 获取矩形中心点Y轴坐标
     * @returns Y坐标
     */
    public func getCenterY(): Float64 {
        this.check(this.left, this.top, this.right, this.bottom)
        return this.top + (this.bottom - this.top) / 2.0
    }

    /**
     * 获取矩形的宽
     * @returns 矩形区域的宽
     */
    public func getWidth(): Float64 {
        return this.right - this.left
    }

    /**
     * 获取矩形的高
     * @returns 矩形区域的高
     */
    public func getHeight(): Float64 {
        return this.bottom - this.top
    }

    /**
     * 检测矩形区域坐标数据的有效性
     * @param left 左上角的X坐标
     * @param top 左上角的Y坐标
     * @param right 右下角的X坐标
     * @param bottom 右下角的Y坐标
     */
    private func check(left: Float64, top: Float64, right: Float64, bottom: Float64): Unit {
        if (right < left || bottom < top || left < 0.0 || right < 0.0 || top < 0.0 || bottom < 0.0) {
            this.left = 0.0
            this.top = 0.0
            this.right = 0.0
            this.bottom = 0.0
            Hilog.error(0x0000,"HighLightGuide4cj","please check the rect params")
        } else {
            this.left = left
            this.top = top
            this.right = right
            this.bottom = bottom
        }
    }
}
