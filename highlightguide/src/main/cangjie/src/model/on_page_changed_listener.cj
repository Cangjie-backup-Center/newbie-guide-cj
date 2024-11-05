/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package highlightguide.model

public interface OnPageChangedListener {

    /**
     * 当前显示的引导页页面的index
     * @param pageIndex 页面索引
     */
    func onPageChanged(pageIndex: Int64): Unit
}
