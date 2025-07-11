/**
 * Created on 2025/8/22
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

@Entry
@Component
class HighlightTest {
    var highLightInfoOfRectF: ?HighLightInfoOfRectF = Option<HighLightInfoOfRectF>.None
    var highLightInfoOfComponent: ?HighLightInfoOfComponent = Option<HighLightInfoOfComponent>.None

    protected override func aboutToAppear() {
        this.highLightInfoOfRectF = HighLightInfoOfRectF(RectF(left: 50.0), HighLightShape.CIRCLE)
    }
    func build() {
        Column() {
            Row() {
                Button("首页").id("highlight_shouye").onClick({
                    evt => Router.back()
                })
            }.margin(top: 10)
            Row() {
                Button("highlight_rectf_None").id("highlight_rectf_isComponentHighLight").onClick({
                    evt =>
                        Hilog.error(0,"","${this.highLightInfoOfRectF?.isComponentHighLight()}")
                })
            }.margin(top: 10)
            Row() {
                Button("highlight_Component_None").id("highlight_Component_isComponentHighLight").onClick({
                    evt =>
                        Hilog.error(0,"","${this.highLightInfoOfComponent?.isComponentHighLight()}")
                })
            }.margin(top: 10)



        }.width(100.percent)
    }

}