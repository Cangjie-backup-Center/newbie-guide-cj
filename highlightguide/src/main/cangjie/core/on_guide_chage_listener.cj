/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package highlightguide.core

public interface OnGuideChangedListener {

    /**
     * 当前引导页组件显示时回调
     * @param controller 引导页组件控制器
     */
    func onShowed(controller: Controller): Unit

    /**
     * 当前引导页组件消失时回调
     * @param controller 引导页组件控制器
     */
    func onRemoved(controller: Controller): Unit
}
