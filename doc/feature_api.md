# newbie-guide-cj 特性文档

## 介绍

newbie-guide-cj 高亮型新手引导组件，通过高亮区域与蒙版背景的明暗度对比，使用户快速锁定重点功能，快速掌握应用基本使用方法。

注意:

- 组件不支持焦点穿透事件。

- 组件 label 需要必传。

- 每个组件的 id 要全局（整个应用内）唯一。

- 每个组件设置的显示次数，应为正整数。

- RectF 矩形区域设置的坐标要基于父组件的坐标，取相对坐标。

- RectF 矩形区域的坐标，左上角的坐标要小于右下角的坐标。

- 目前仅支持透明度动画。

- padding 参数只对高亮区域为带有 id 的组件有效。

- round 参数只在 shape = HighLightShape.ROUND_RECTANGLE 时有效。

- alwaysShow 的优先级高于 showCounts。

- everywhereCancleable 的优先级高于额外配置中的点击事件。

- HighLightDrewListener 的优先级高于 HighLightShape 配置。

## 1 高亮引导页组件控制器

### 1.1 OnGuideLifeCycleListener Interface API Description

高亮组件生命周期监听接口

```cangjie
public interface OnGuideLifeCycleListener {

    /**
     * 组件蒙版即将加载到页面上，对应 onAppear 回调（在创建自定义组件的新实例后，在执行 build() 函数之前执行）
     * 
     * 返回 - Unit
     * 起始版本： 13
     */
    func onGuideAppear(): Unit

    /**
     * 组件蒙版即将从页面上移除，对应 onDisAppear 回调（在自定义组件析构销毁之前执行）
     * 
     * 返回 - Unit
     * 起始版本： 13
     */
    func onGuideDisAppear(): Unit

    /**
     * 指示组件的动画是否正在运行
     *
     * 参数 isAnimationRunning 是否有动画正在运行
     * 返回 - Unit
     * 起始版本： 13
     */
    func onAnimationRunning(isAnimationRunning: Bool): Unit
}
```
### 1.2 Controller class API Description

高亮引导页组件控制器

```cangjie
public class Controller <: OnGuideLifeCycleListener {

    /**
     * 开始显示引导页
     *
     * 返回 - Unit
     * 起始版本： 13
     */
    public func show(): Unit 

    /**
     * 设置要显示的引导页页数
     *
     * 参数 position - 引导页的 index，index 从 0 开始，若 position < 0 或 position > 引导页页数，显示上一个引导页
     * 返回 - Unit
     * 起始版本： 13
     */
    public func showPage(position: Int64): Unit

    /**
     * 显示上一个引导页
     *
     * 返回 - Unit
     * 起始版本： 13
     */
    public func showPreviewPage(): Unit

    /**
     * 移除引导页蒙版显示
     *
     * 返回 - Unit
     * 起始版本： 13
     */
    public func remove(): Unit

    /**
     * 判断当前引导页是否正在显示
     *
     * 返回 - 引导页蒙版层是否正在显示
     * 起始版本： 13
     */
    public func isShowing(): Bool

    /**
     * 当前组件是否有动画运行，如果有，则不支持控制引导页
     * 
     * 返回 - 当前组件是否有动画在运行
     * 起始版本： 13
     */
    public func isAnimationRunning(): Bool

    /**
     * 重置组件标签，即重置组件显示次数为 0
     *
     * 参数 label - 组件标签，可选参数，默认 ""
     * 返回 - Unit
     * 起始版本： 13
     */
    public func resetLabel(label!: String): Unit
}

```
## 2 高亮组件通用配置构造类

### 2.1 HighLightGuideBuilder class API Description

高亮组件通用配置构造类

```cangjie
public class HighLightGuideBuilder {

    /**
     * 设置引导页名称，必须设置，用于存储引导页显示次数，引导页标签最好设置唯一
     *
     * 参数 label - 引导页标签名称
     * 返回 HighLightGuideBuilder - 引导页组件的配置项
     * 起始版本： 13
     */
    public func setLabel(label: String): HighLightGuideBuilder

    /**
     * 获取引导页名称
     *
     * 返回 String - 引导页名称
     * 起始版本： 13
     */
    public func getLabel(): String

    /**
     * 设置引导页的显示次数
     *
     * 参数 count - 显示次数
     * 返回 HighLightGuideBuilder - 引导页组件的配置项
     * 起始版本： 13
     */
    public func setShowCounts(count: Int64): HighLightGuideBuilder

    /**
     * 是否总是显示引导页，即是否无限次的显示
     * 默认为 false，如果设置为 true，{HighLightGuideBuilder 的 setShowCounts} 将失效
     *
     * 参数 isAlways - 永久显示
     * 返回 HighLightGuideBuilder - 引导页组件的配置项
     * 起始版本： 13
     */
    public func alwaysShow(isAlways: Bool): HighLightGuideBuilder

    /**
     * 添加引导页
     *
     * 参数 page -  引导页对象
     * 返回 HighLightGuideBuilder - 引导页组件的配置项
     * 起始版本： 13
     */
    public func addGuidePage(page: GuidePage): HighLightGuideBuilder

    /**
     * 添加引导页组件的可见状态监听
     *
     * 参数 listener - 状态监听器
     * 返回 HighLightGuideBuilder - 引导页组件的配置项
     * 起始版本： 13
     */
    public func setOnGuideChangedListener(listener: ?OnGuideChangedListener): HighLightGuideBuilder

    /**
     * 添加页面切换监听器
     *
     * 参数 listener - 页面切换监听器
     * 返回 HighLightGuideBuilder - 引导页组件的配置项
     * 起始版本： 13
     */
    public func setOnPageChangedListener(listener: ?OnPageChangedListener): HighLightGuideBuilder
}

```

### 2.2 OnGuideChangedListener interface API Description

引导页组件的可见状态监听接口

```cangjie
public interface OnGuideChangedListener {

    /**
     * 当前引导页组件显示时回调
     *
     * 参数 controller - 引导页组件控制器
     * 返回 Unit 
     * 起始版本： 13
     */
    func onShowed(controller: Controller): Unit

    /**
     * 当前引导页组件消失时回调
     *
     * 参数 controller - 引导页组件控制器
     * 返回 Unit 
     * 起始版本： 13
     */
    func onRemoved(controller: Controller): Unit
}
```

### 2.3 setOnPageChangedListener interface API Description

页面切换监听接口

```cangjie
public interface OnPageChangedListener {

    /**
     * 当前显示的引导页页面的索引
     *
     * 参数 pageIndex 页面索引,从 0 开始
     * 返回 Unit
     * 起始版本： 13
     */
    func onPageChanged(pageIndex: Int64): Unit
}
```

## 3 引导页

### 3.1 GuidePage class API Description

引导页配置

```cangjie
public class GuidePage {
    /**
     * 创建引导页实例
     *
     * 返回 GuidePage - 引导页实例
     * 起始版本： 13
     */
    public static func newInstance(): GuidePage

    /**
     * 添加高亮显示组件，可设置高亮区域形状
     *
     * 参数 highLight - 组件 id(整个应用唯一)
     * 参数 shape - 高亮区域形状，默认 HighLightShape.RECTANGLE
     * 参数 round - 圆角矩形的圆角弧度，只在 shape 为 HighLightShape.ROUND_RECTANGLE时有效，默认 0.0
     * 参数 padding - 高亮区域边缘相对于组件实际区域的边距（该属性只针对高亮区域为组件时有效）
     * 返回 GuidePage - 当前引导页实例
     * 起始版本： 13
     */
    public func addHighLight(highLight: String, shape!: HighLightShape = HighLightShape.RECTANGLE,
        round!: Float64, padding!: Float64): GuidePage
        
    /**
     * 添加高亮显示区域
     * 
     * 参数 rectF - 高亮区域
     * 参数 shape - 高亮区域形状，默认 HighLightShape.RECTANGLE
     * 参数 round -  圆角矩形的圆角弧度，只在 shape 为 HighLightShape.ROUND_RECTANGLE 时有效，默认 0.0 
     * 返回 GuidePage - 当前引导页实例
     * 起始版本： 13
     */
    public func addHighLight(rectF: RectF, shape!: HighLightShape , round!: Float64): GuidePage

    /**
     * 添加带有额外参数的高亮组件
     *
     * 参数 componentId - 组件 id（整个应用内唯一）
     * 参数 shape - 高亮区域形状，默认 HighLightShape.RECTANGLE
     * 参数 round - 圆角矩形的圆角弧度，只在 shape 为 HighLightShape.ROUND_RECTANGLE 时有效
     * 参数 padding - 高亮区域边缘相对于组件实际区域的边距（该属性只针对高亮区域为组件时有效，默认 0.0
     * 参数 options - 额外参数，默认  Option<HighLightOptions>.None
     * 返回 GuidePage - 当前引导页实例
     * 起始版本： 13
     */
    public func addHighLightWithOptions(componentId: String, shape!: HighLightShape,
        round!: Float64, padding!: Float64, options!: ?HighLightOptions): GuidePage

    /**
     * 添加带有额外参数的高亮区域
     *
     * 参数 rectF - 高亮区域
     * 参数 shape - 高亮区域形状，默认 HighLightShape.RECTANGLE
     * 参数 round - 圆角矩形的圆角弧度，只在 shape 为 HighLightShape.ROUND_RECTANGLE 时有效，默认 0.0
     * 参数 options - 额外参数，默认 Option<HighLightOptions>.None
     * 返回 GuidePage - 当前引导页实例
     * 起始版本： 13
     */
    public func addHighLightWithOptions(rectF: RectF, shape!: HighLightShape,
        round!: Float64, options!: ?HighLightOptions): GuidePage

    /**
     * 设置引导页的背景色
     *
     * 参数 backgroundColor - 背景色，默认：0xb2000000
     * 返回 GuidePage - 当前引导页实例
     * 起始版本： 13
     */
    public func setBackgroundColor(backgroundColor: UInt32): GuidePage

    /**
     * 获取引导页蒙版背景色
     *
     * 返回 - 引导页蒙版背景色
     * 起始版本： 13
     */
    public func getBackgroundColor(): UInt32

    /**
     * 设置引导页进入动画
     *
     * 参数 enterAnimation - 引导页进入动画，参考 cangjieUI AnimatorOptions 配置
     * 返回 GuidePage - 当前引导页实例
     * 起始版本： 13
     */
    public func setEnterAnimation(enterAnimation: ?AnimatorOptions): GuidePage

    /**
     * 获取引导页进入动画参数
     *
     * 返回 - 引导页进入动画
     * 起始版本： 13
     */
    public func getEnterAnimation(): ?AnimatorOptions

    /**
     * 设置引导页退出动画
     *
     * 参数 exitAnimation - 引导页的退出动画，参考 cangjieUI AnimatorOptions 配置
     * 返回 GuidePage - 当前引导页实例
     * 起始版本： 13
     */
    public func setExitAnimation(exitAnimation: ?AnimatorOptions): GuidePage

    /**
     * 获取引导页退出动画
     *
     * 返回 - 引导页退出动画
     * 起始版本： 13
     */
    public func getExitAnimation(): ?AnimatorOptions

    /**
     * 设置当前引导页是否支持点击任意位置切换下一页或移除
     *
     * 参数 everywhereCancelable - 是否支持点击任意位置切换下一页或移除，默认 true
     * 返回 GuidePage - 当前引导页实例
     * 起始版本： 13
     */
    public func setEverywhereCancelable(everywhereCancelable: Bool): GuidePage

    /**
     * 获取当前引导页是否支持点击任意位置切换下一页或移除
     *
     * 返回 - 是否支持点击任意位置切换下一页或移除
     * 起始版本： 13
     */
    public func isEverywhereCancelable(): Bool

    /**
     * 获取当前引导页是否有高亮区域
     *
     * 返回 - 当前引导页是否有高亮区域
     * 起始版本： 13
     */
    public func isEmpty(): Bool

    /**
     * 获取当前引导页中所有高亮对象集合
     *
     * 返回 - 高亮区域对象集合
     * 起始版本： 13
     */
    public func getHighLights(): ArrayList<HighLight>

    /**
     * 设置当前引导页的引导层
     *
     * 参数 indicator - 引导层插槽，对应 @Builder 注解修饰的布局,必传
     * 返回 GuidePage - 当前引导页实例
     * 起始版本： 13
     */
    public func setHighLightIndicator(indicator: ?(CustomView) -> ViewBuilder): GuidePage
}

```

### 3.2 RectF class API Description

高亮显示区域

```cangjie
public class RectF {

    /**
     * 高亮显示区域设置
     * 矩形区域设置的坐标要基于父组件的坐标，取相对坐标。
     * left <= right，top <= bottom 
     *
     * 参数 left - 左侧相对父组件的坐标，若值小于 0.0 ，默认 0.0
     * 参数 top - 上边相对父组件的坐标，默认 0.0，若值小于 0.0 ，默认 0.0
     * 参数 right - 右侧相对父组件的坐标，默认 0.0，若值小于 0.0 ，默认 0.0
     * 参数 bottom - 底部相对父组件的坐标，默认 0.0，若值小于 0.0 ，默认 0.0
     * 起始版本： 13
     */
    public init(left!: Float64, top!: Float64, right!: Float64, bottom!: Float64)
    
    /**
     * 获取矩形中心点 X 轴坐标
     *
     * 返回 - x 坐标
     * 起始版本： 13
     */
    public func getCenterX(): Float64

    /**
     * 获取矩形中心点 Y 轴坐标
     *
     * 返回 - Y 坐标
     * 起始版本： 13
     */
    public func getCenterY(): Float64

    /**
     * 获取矩形的宽
     *
     * 返回 - 矩形区域的宽
     * 起始版本： 13
     */
    public func getWidth(): Float64

    /**
     * 获取矩形的高
     *
     * 返回 - 矩形区域的高
     * 起始版本： 13
     */
    public func getHeight(): Float64 

}

```

### 3.3 HighLightOptionsBuilder class API Description

高亮区域的额外配置构建类。

```cangjie
public class HighLightOptionsBuilder {

    /**
     * 高亮区域的额外配置构建初始化
     * 起始版本： 13
     */
    public init()

    /**
     * 高亮点击事件
     *
     * 参数 listener - 点击事件回调
     * 返回 - 额外配置构建类
     * 起始版本： 13
     */
    public func setOnClickListener(listener: ?OnClickListener): HighLightOptionsBuilder

    /**
     * 为高亮区域添加重绘监听
     *
     * 参数 listener - 重绘高亮区域图形的监听
     * 返回 - 额外配置构建类
     * 起始版本： 13
     */
    public func setOnHighLightDrewListener(listener: ?OnHighLightDrewListener): HighLightOptionsBuilder

    /**
     * 是否每次显示引导页都重新获取组件坐标
     *
     * 参数 isFetchLocation - 是否每次显示引导页都重新获取组件坐标，默认 false
     * 返回 - 额外配置构建类
     * 起始版本： 13
     */
    public func isFetchLocationEveryTime(isFetchLocation: Bool): HighLightOptionsBuilder

    /**
     * 获取高亮区域的额外配置项
     *
     * 返回 - 额外配置构建类
     * 起始版本： 13
     */
    public func build(): HighLightOptions
}

```

### 3.4 OnClickListener interface API Description

高亮区域点击事件接口

```cangjie
public interface OnClickListener {

    /**
     * 高亮区域的点击事件
     *
     * 返回 - Unit
     * 起始版本： 13
     */
    func onClick(): Unit
}
```

### 3.5 OnHighLightDrewListener interface API Description

自定义高亮区域的显示图形

```cangjie
public interface OnHighLightDrewListener {

    /**
     * 自定义高亮区域的显示图形
     *
     * 参数 canvasContext2d - 画布控制上下文，使用方式参考 cangjie UI API 介绍
     * 参数 rectF - 高亮区域
     * 起始版本： 13
     */
    func onHighLightDrew(canvasContext2d: CanvasRenderingContext2D, rectF: RectF): Unit
}
```

### 3.6 HighLightShape enum API Description

高亮图形样式

```cangjie
// 起始版本： 13
public enum HighLightShape {
    | CIRCLE // 圆形
    | RECTANGLE // 矩形
    | OVAL // 椭圆
    | ROUND_RECTANGLE // 圆角矩形
}
```
## 4 高亮引导页组件

### 4.1 HighLightGuideComponent Component API Description

高亮引导页组件


```cangjie
// 起始版本： 13
@Component
public class HighLightGuideComponent {
    
    @BuilderParam
    var highLightContainer: () -> Unit            // 限制引导页组件的蒙版覆盖的 UI 组件，同时根据该组件限制引导页组件的 size
    
    @BuilderParam
    var currentHLIndicator: () -> Unit            // 每个引导页中的引导层布局，可不设置

    var builder: ?HighLightGuideBuilder           // 引导页的通用配置类，需要非空

    var onReady: (controller: Controller) -> Unit // 通知应用引导页组件即将显示到 UI 布局上，通知用户获取引导页布局的 Controller 控制器

    var globalContext: ?AbilityContext           // 上下文
}
```

## 5 示例

```cangjie
import highlightguide.*
import highlightguide.model.*
import ohos.router.*
import highlightguide.core.HighLightGuideBuilder
import highlightguide.core.Controller
import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.hilog.Hilog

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
                    currentHLIndicator: unsafe {zeroValue<(CustomView) -> ViewBuilder>()},
                    builder: this.builder,
                    globalContext: globalAbilityContext,
                    onReady: {
                        controller: Controller => this.controller = controller
                    }
                )
            }
        }.width(100.percent)
    }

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
                }.margin(top: 10)
            }.alignItems(HorizontalAlign.Start).width(100.percent).height(40.percent)

            Column(10) {
                Button("指定RectF高亮").onClick({
                    => Router.push(url: "Second")
                })
            }.position(x: 0.percent, y: 40.percent)
        }.alignItems(HorizontalAlign.Start).width(100.percent).height(100.percent)
    }

    @Builder
    private func SimpleIndicator() {
        Text("提示：下一步点击 指示 RectF 高亮").fontColor(0xffffff).position(x: 0, y: 50)
        Image(@r(app.media.icon)).width(300.px).height(300.px).position(x: 40, y: 100)
    }
}
```
