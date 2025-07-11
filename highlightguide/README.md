<div align="center">
<h1>newbie-guide-cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.0.1-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v1.0.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-NA-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## 介绍 

newbie-guide-cj 高亮型新手引导组件，通过高亮区域与蒙版背景的明暗度对比，使用户快速锁定重点功能，快速掌握应用基本使用方法。

<p align="left">
<img src="https://raw.gitcode.com/Cangjie-TPC/newbie-guide-cj/files/develop/doc/assets/highlightguide.gif"  width="30%">
<img src="https://raw.gitcode.com/Cangjie-TPC/newbie-guide-cj/files/develop/doc/assets/highlightguide2.gif"  width="30%">
</p>

## 特性

- 提供新手引导页能力；
- 支持设置多页引导页，每个引导页中支持设置多个高亮区域；
- 支持控制引导页显示、移除，显示上一个引导页，显示指定引导页；
- 支持透明度动画；
- 支持设置引导页的显示次数；

### 源码目录

```shell
├─ AppScope
├─ doc            # API文档和使用手册存放目录                   
├─ entry          # 示例代码文件夹                  
├─ highlightguide # highlightguide 库源目录                  
│  └─ src
│      └─ main
│          ├─ cangjie
│          │  └─ src                                     
│          │      ├─ core                         # 高亮引导页组件控制器及通用配置构造类
│          │      ├─ model                        # 用于构建高亮引导页组件的数据模型,引导页组件的高亮区域点击事件监听、显示/移除监听、页面切换监听、高亮区域重绘监听
│          │      └─ highlight_guide_component.cj # 高亮引导页组件
│          └─ resources
├─ hvigor     # 构建工具目录
└─ README.md  # newbie-guide-cj 介绍及使用说明
```
## 接口说明

主要类和函数接口说明详见 [API](https://gitcode.com/Cangjie-TPC/newbie-guide-cj/blob/develop/doc/feature_api.md)

## 使用说明
1. 通过中心仓下载安装
    ```text
    ohpm install @cangjie-tpc/newbieguide
    ```
2. 通过 module 引入
    1. 克隆下载项目
    2. 将 highlightguide 模块拷贝到应用项目下
    3. 修改自身应用 entry 下的 oh-package.json5 文件，在 dependencies 字段添加 "highlightguide": "file:../highlightguide"
      ```json
      {
         "name": "entry",
         "version": "1.0.0",
         "description": "Please describe the basic information.",
         "main": "",
         "author": "",
         "license": "",
        "dependencies": {
            "highlightguide": "file:../highlightguide"
        }
      }
      ```
    4. 修改自身应用 entry/src/main/cangjie 下的 cjpm.toml 文件，在 [dependencies] 字段下添加:
       ```toml
       [dependencies]
           highlightguide = {path = "../highlightguide", version = "1.0.0"}
       ```
       或者
        ```toml
       [dependencies]
            [dependencies.highlightguide]
                path = "../highlightguide"
                version = "1.0.0"
       ```
    5. 在项目中使用 import highlightguide.* 引用 highlightguide 项目
       ```cangjie
       import highlightguide.*
       ```
3. 把 newbie-guide-cj 作为三方库依赖引入
    1. 目标工程把 newbie-guide-cj 依赖库作为 git submodule 引入

    ```bash
    > cd $工程根目录
    > mkdir third-party
    > cd third-party
    > git submodule add "https://gitcode.com/Cangjie-TPC/newbie-guide-cj.git"
    ```
    2. 修改自身应用 entry/src/main/cangjie 下的 cjpm.toml 文件，添加依赖
    ```toml
    [dependencies]
        highlightguide = {path = "../third-party/newbie-guide-cj/highlightguide", version = "1.0.0"}
     ```
    或者
   ```toml
    [dependencies]
        [dependencies.highlightguide]
            path = "../third-party/newbie-guide-cj/highlightguide"
            version = "1.0.0"
   ```
    3. 在项目中使用 highlightguide 组件
       ```cangjie
       import highlightguide.*
       ```

## 功能示例

详见 `entry`

#### 高亮引导组件示例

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
            RectF(0.0, top: 310.0, right: 200.0, bottom: 360.0))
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
备注：用例中的 `globalAbilityContext` 实现是在自身应用 `entry\src\main\cangjie\main_ability.cj`中定义赋值：

```cangjie
//1.引包
internal import ohos.ability.AbilityContext

//2.定义变量 globalAbilityContext
public var globalAbilityContext: Option<AbilityContext> = Option<AbilityContext>.None

class MainAbility <: Ability {
    public init() {
        super()
        registerSelf()
    }

    public override func onCreate(want: Want, launchParam: LaunchParam): Unit {
        AppLog.info("MainAbility OnCreated.${want.abilityName}")
        //3. 变量 globalAbilityContext 赋值
        globalAbilityContext = Option<AbilityContext>.Some(this.context)
        match (launchParam.launchReason) {
            case LaunchReason.START_ABILITY => AppLog.info("START_ABILITY")
            case _ => ()
        }
    }

    public override func onWindowStageCreate(windowStage: WindowStage): Unit {
        AppLog.info("MainAbility onWindowStageCreate.")
        windowStage.loadContent("Mains")
    }
}
```

效果图如下：

<p align="left">
<img src="https://raw.gitcode.com/Cangjie-TPC/newbie-guide-cj/files/develop/doc/assets/highlightguide3.gif"  width="30%">
</p>

## 约束与限制

在下述版本验证通过：

    DevEco Studio 5.1.0.828SP1
    Cangjie Support Plugin 5.1.0.828
    Cangjie Compiler: 1.0.0

## 开源协议

本项目基于 [Apache License 2.0](./LICENSE)，请自由的享受和参与开源。

## 参与贡献

欢迎给我们提交 PR，欢迎给我们提交 Issue，欢迎参与任何形式的贡献。
