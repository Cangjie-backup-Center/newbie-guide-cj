/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package highlightguide.model

import ohos.component.CanvasRenderingContext2D

public interface OnHighLightDrewListener {

    /**
     * 自定义高亮区域的显示图形
     * @param canvasContext2d 画布控制上下文
     * @param rectF 高亮区域
     */
    func onHighLightDrew(canvasContext2d: CanvasRenderingContext2D, rectF: RectF): Unit
}
