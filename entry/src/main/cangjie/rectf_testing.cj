/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

@Entry
@Component
class RectFindexTest {
    private var rectf: RectF = RectF(left: 0.0, top: 50.0, right: 200.0, bottom: 200.0)
    private var rectf1: RectF = RectF(left: 0.0, top: 0.0, right: 0.0, bottom: 0.0)
    @State var centerX: Float64 = 0.0
    @State var centerY: Float64 = 0.0
    @State var getWidth: Float64 = 0.0
    @State var getHeight: Float64 = 0.0

    func build() {
        Column() {
            Row() {
                Button("首页").id("rectf_shouye").onClick({
                    evt => Router.back()
                })
                Button("check").id("rectFcheck").onClick({
                    evt =>
                        this.rectf1 = RectF(RectF(left: 100.0, top: 200.0, right: 50.0, bottom: 100.0))
                })
            }.margin(top: 10)
            Row() {
                Text("getCenterX getCenterY").width(this.rectf.getCenterX()).height(this.rectf.getCenterY()).backgroundColor(Color.RED)
            }.margin(top: 10)
            Row() {
                Text("getWidth getHeight").width(this.rectf.getWidth()).height(this.rectf.getHeight()).backgroundColor(Color.BLUE)
            }.margin(top: 10)
            Row() {
                Button("init(left: RectF)").id("rectFInit").onClick({
                    evt =>
                        this.rectf1 = RectF(RectF(left: 0.0, top: 100.0, right: 300.0, bottom: 400.0))
                        this.centerX = this.rectf1.getCenterX()
                        this.centerY = this.rectf1.getCenterY()
                        this.getWidth = this.rectf1.getWidth()
                        this.getHeight = this.rectf1.getHeight()
                })
            }.margin(top: 10)
            Row() {
                Text("getCenterX getCenterY").width(this.centerX).height(this.centerY).backgroundColor(Color.RED)
            }.margin(top: 10)
            Row() {
                Text("getWidth getHeight").width(this.getWidth).height(this.getHeight).backgroundColor(Color.BLUE)
            }.margin(top: 10)

        }.width(100.percent)
    }


}

