/**
 * Created on 2025/8/22
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

@Entry
@Component
class ControlTest {
    private var builder: HighLightGuideBuilder = HighLightGuideBuilder()
    private var controller: ?Controller = None

    protected override func aboutToAppear() {
        let visibleChangeListener: OnGuideChangedListener = MyOnGuideChangedListener()
    }
    
    func build() {
        Column() {
            Stack() {
                HighLightGuideComponent(
                    highLightContainer: this.HighLightComponent,
                    currentHLIndicator: currentHLIndicator,
                    builder: this.builder,
                    globalContext: globalAbilityContext,
                    onReady: {
                        controllerParam: Controller => this.controller = controllerParam
                    }
                )
            }.width(100.percent).height(100.percent)
        }.width(100.percent)
    }

    @Builder
    private func currentHLIndicator() {}

    @Builder
    private func FirstIndicator() {
        Column() {
            Image(@r(app.media.icon)).id("listenerback").width(300.px).height(300.px).position(x: 35.percent, y: 30.percent)
        }.width(100.percent).height(100.percent).justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center)
    }

    @Builder
    private func HighLightComponent() {
        Column() {
            Row() {
                Button("首页").id("controlshouye").onClick({
                    evt => Router.back()
                })
             }.margin(top: 10)
            Row() {
                Button("setLabel").id("setLabel1").onClick({
                    evt => this.builder = this.builder.setLabel("")
                })
             }.margin(top: 10)
            Row() {
                Button("setLabel2").id("setLabel2").onClick({
                    evt => this.builder = this.builder.setLabel("setLabel1").alwaysShow(false).setShowCounts(0)
                })
            }.margin(top: 10)
            Row() {
                 Button("setLabel3").id("setLabel3").onClick({
                    evt => this.builder = this.builder.setLabel("setLabel3").alwaysShow(true).setShowCounts(2)
                })
             }.margin(top: 10)
            Row() {
                 Button("show").id("control_show").onClick({
                    evt => if (let Some(controller) <- this.controller) {
                        controller.show()
                    }
                })
            }.margin(top: 10)

        }.alignItems(HorizontalAlign.Start).width(100.percent).height(40.percent)

    }
}