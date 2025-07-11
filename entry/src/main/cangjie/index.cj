package ohos_app_cangjie_entry

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
import ohos.state_macro_manage.*

internal import ohos.hilog.Hilog
internal import ohos.resource_manager.*
internal import ohos.router.*

internal import highlightguide.*
internal import highlightguide.model.*
internal import highlightguide.core.*

internal import ohos.prompt_action.*
internal import ohos.animator.*
internal import std.convert.*

@Entry
@Component
class EntryView {
    private var builder: ?HighLightGuideBuilder = Option<HighLightGuideBuilder>.None
    private var controller: ?Controller = Option<Controller>.None

    protected override func aboutToAppear() {
        this.builder = HighLightGuideBuilder().setLabel("guide1").alwaysShow(true).addGuidePage(
            GuidePage.newInstance().addHighLight('Simple').addHighLight(
            RectF(left: 0.0, top: 310.0, right: 200.0, bottom: 360.0))
        .setHighLightIndicator(this.SimpleIndicator))
    }

    func build() {
        Column {
            Stack() {
                HighLightGuideComponent(
                    highLightContainer: this.HighLightComponent,
                    currentHLIndicator: this.currentHLIndicator,
                    builder: this.builder,
                    globalContext: AppStorage.get<AbilityContext>("globalAbilityContext"),
                    onReady: {
                        controller: Controller => this.controller = controller
                    }
                )
            }
        }.width(100.percent)
    }

    @Builder
    private func currentHLIndicator() {}

    @Builder
    private func HighLightComponent() {
        Column() {
            Column() {
                Row() {
                    Button("简单使用").onClick(
                        {
                        => if (let Some(controller) <- this.controller) {
                            controller.show()
                        }
                    }).id("Simple")
                    Button("对话框形式").id("duihuakuang").onClick({
                        => Router.push(url: "ThirdDialog")
                    })
                    Button("Anchor").id("anchorindex").onClick({
                        => Router.push(url: "FourthAnchor")
                    })
                    Button("监听").id("listenerindex").onClick({
                        => Router.push(url: "FifthListener")
                    })
                }.margin(top: 10)
            }.alignItems(HorizontalAlign.Start).width(100.percent).height(40.percent)

            Column(10) {
                Button("指定RectF高亮").id("rectfindex").onClick({
                    => Router.push(url: "Second")
                })
                Button("多页引导页").id("moreindex").onClick({
                    => Router.push(url: "SixthMultiGuidePage")
                })
                Button("参数输入页").onClick({
                    => Router.push(url: "InputGuideParams")
                })
                Button("GuidePage测试页").id("guidePageindex").onClick({
                    => Router.push(url: "GuidePageTest")
                })
                Button("RectF测试页").id("RectFindex").onClick({
                    => Router.push(url: "RectFindexTest")
                })
                Button("Highlight测试页").id("HighlightFindex").onClick({
                    => Router.push(url: "HighlightTest")
                })
                Button("control测试页").id("ControlTestindex").onClick({
                    => Router.push(url: "ControlTest")
                })
                Button("ComponentRectFUtilTest").id("ComponentRectFUtilTest").onClick({
                    => Router.push(url: "ComponentRectFUtilTest")
                })
            }.position(x: 0.percent, y: 40.percent)
        }.alignItems(HorizontalAlign.Start).width(100.percent).height(100.percent)
    }

    @Builder
    private func SimpleIndicator() {
        Text("提示：下一步点击 指示 RectF 高亮").fontColor(0xffffff).position(x: 0, y: 50)
        Image(@r(app.media.icon)).width(300.px).height(300.px).position(x: 40, y: 100).id("simple_back")
    }
}

