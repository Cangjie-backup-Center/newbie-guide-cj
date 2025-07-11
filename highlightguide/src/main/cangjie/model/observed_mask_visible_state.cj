/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package highlightguide.model

import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.hilog.Hilog

@Observed
public class ObservedMaskVisibleState {
    @Publish
    var globalShowGuideMask: Bool = false

    /**
     * 设置引导页蒙版显示状态
     * @param show 是否显示引导页蒙版
     */
    public func setShowGuideMask(show: Bool): Unit {
        this.globalShowGuideMask = show
    }

    /**
     * 获取引导页蒙版显示状态
     * @returns 蒙版是否正在显示
     */
    public func isShowGuideMask(): Bool {
        return this.globalShowGuideMask
    }
}
