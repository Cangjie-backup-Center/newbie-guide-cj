/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package highlightguide.model

import ohos.component.*
import ohos.base.*
import std.convert.*
import stdx.encoding.json.*
import ohos.hilog.Hilog

public class ComponentRectFUtil {
    /**
     * 获取组件的矩形区域
     * @param parentId 父组件Id
     * @param componentId 组件Id
     * @returns 组件的矩形区域
     */
    public static func getComponentRectF(parentId: String, componentId: String): ?RectF {
        if (parentId == "" || componentId == "") {
            return Option<RectF>.None
        }
        let highLightContainerRect: ?RectF = ComponentRectFUtil.componentGlobalRect(parentId)
        if (highLightContainerRect.isNone()) {
            return Option<RectF>.None
        }
        let componentRect: ?RectF = ComponentRectFUtil.componentGlobalRect(componentId)
        if (componentRect.isNone()) {
            return Option<RectF>.None
        }
        var childLeft: Float64 = 0.0
        var childTop: Float64 = 0.0

        var childRight: Float64 = 0.0

        var childBottom: Float64 = 0.0
        if (componentRect().left > highLightContainerRect().right || componentRect().right < highLightContainerRect().
            left) {
            childLeft = 0.0
            childRight = 0.0
        }
        if (componentRect().top > highLightContainerRect().bottom || componentRect().bottom < highLightContainerRect().
            top) {
            childTop = 0.0
            childBottom = 0.0
        }

        childLeft = px2vp((componentRect().left - highLightContainerRect().left).px)().value
        childRight = px2vp((componentRect().right - highLightContainerRect().left).px)().value
        childTop = px2vp((componentRect().top - highLightContainerRect().top).px)().value
        childBottom = px2vp((componentRect().bottom - highLightContainerRect().top).px)().value
        return RectF(left: childLeft, top: childTop, right: childRight, bottom: childBottom)
    }

    /**
     * 获取组件的相对于屏幕左上角的px坐标
     * @param id 组件id
     * @returns 组件的矩形区域
     */
    public static func componentGlobalRect(id: String): ?RectF {
        if (id == "") {
            return None
        }
        let strJson: String = getInspectorByKey(id)
        if (strJson != "") {
            let obj = JsonValue.fromStr(strJson).asObject()
            let fields = obj.getFields()
            let children = fields.get("$rect")().toString()
            let strArr = children.split(",")
            let originLeft: Float64 = Float64.parse(strArr[0][2..])
            var temp = strArr[1]
            let originTop: Float64 = Float64.parse(temp[..temp.size - 1])
            temp = strArr[2]
            let originRight: Float64 = Float64.parse(temp[1..])
            temp = strArr[3]
            let originBottom: Float64 = Float64.parse(temp[0..temp.size - 2])
            let globalRectF = RectF(left: originLeft, top: originTop, right: originRight, bottom: originBottom)
            return globalRectF
        } else {
            return None
        }
    }

    /**
     * 获取指定点是否在指定区域内
     * @param pointX 指定点的x坐标
     * @param pointY 指定点的y坐标
     * @param rect 指定区域
     * @returns 指定点是否在指定区域内
     */
    public static func pointInRectF(pointX: Float64, pointY: Float64, rect: RectF): Bool {
        if (pointX < rect.left || pointX > rect.right) {
            return false
        }
        if (pointY < rect.top || pointY > rect.bottom) {
            return false
        }
        if (rect.left >= rect.right || rect.top >= rect.bottom) {
            return false
        }
        return true
    }
}
