/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package highlightguide.model

import ohos.state_manage.*
import ohos.state_macro_manage.*

@Observed
public class ObservedPageIndex {
    @Publish
    var globalCurrentPageIndex: Int64 = -1

    /**
     * 设置引导页index
     * @param index 引导页索引
     */
    public func setCurrentPageIndex(index: Int64): Unit {
        this.globalCurrentPageIndex = index
    }

    /**
     * 获取引导页的索引
     * @returns 引导页索引
     */
    public func getCurrentPageIndex(): Int64 {
        return this.globalCurrentPageIndex
    }
}
