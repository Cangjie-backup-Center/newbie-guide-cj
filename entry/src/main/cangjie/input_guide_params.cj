/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.router.*
import highlightguide.*
import highlightguide.model.*
import highlightguide.core.*
import ohos.hilog.*
import ohos.prompt_action.*
import ohos.animator.*
import std.convert.*

class MyOnGuideChangedListener1 <: OnGuideChangedListener {
    public func onShowed(controller: Controller) {
        PromptAction.showToast(message: "引导页显示")
    }
    public func onRemoved(controller: Controller) {
        PromptAction.showToast(message: "引导页隐藏")
    }
}

class MyOnPageChangedListener <: OnPageChangedListener {
    public func onPageChanged(pageIndex: Int64) {
        PromptAction.showToast(message: "当前引导页index： ${pageIndex} ")
    }
}

class MyOnClickListener <: OnClickListener {
    public func onClick() {
        PromptAction.showToast(message: "点击了高亮区域")
    }
}

class MyOnHighLightDrewListener <: OnHighLightDrewListener {
    public func onHighLightDrew(context2d: CanvasRenderingContext2D, rectF: RectF) {
        context2d.beginPath()
        context2d.moveTo(rectF.left + rectF.getWidth() / 2.0, rectF.top)
        context2d.lineTo(rectF.right, rectF.bottom)
        context2d.lineTo(rectF.left, rectF.bottom)
        context2d.closePath()
        context2d.fillStyle(0xffff00)
        context2d.fill()
    }
}

var originBuilder: ?HighLightGuideBuilder = None

@Entry
@Component
class InputGuideParams {
    @State
    var builder: ?HighLightGuideBuilder = Option<HighLightGuideBuilder>.None
    @State
    var specialIndex: Int64 = 0
    private var controller: ?Controller = None
    @Provide
    var guideVisibleStateListener: OnGuideChangedListener = MyOnGuideChangedListener1()
    @Provide
    var pageChangeListener: OnPageChangedListener = MyOnPageChangedListener()
    @Provide
    var clickListener: OnClickListener = MyOnClickListener()
    @Provide
    var drewListener: OnHighLightDrewListener = MyOnHighLightDrewListener()
    @Provide
    var enterAnimation: AnimatorOptions = AnimatorOptions(
        duration: 500,
        easing: "friction",
        delay: 0,
        fill: AnimatorFill.Forwards,
        direction: AnimatorDirection.Normal,
        iterations: 1,
        begin: 0.0,
        end: 1.0
    )
    @Provide
    var exitAnimation: AnimatorOptions = AnimatorOptions(
        duration: 500,
        easing: "friction",
        delay: 0,
        fill: AnimatorFill.Forwards,
        direction: AnimatorDirection.Normal,
        iterations: 1,
        begin: 1.0,
        end: 0.0
    )

    protected override func aboutToAppear() {
        this.builder = HighLightGuideBuilder().setLabel("guide7").alwaysShow(true) // 总是显示，调试时可以打开
            .addGuidePage(
            GuidePage.newInstance().addHighLight(RectF(0.0, top: 300.0, right: 200.0, bottom: 360.0)))
        originBuilder = this.builder
    }
    func build() {
        Column() {
            Stack() {
                HighLightGuideComponent(
                    highLightContainer: this.BaseComponent,
                    currentHLIndicator: this.currentHLIndicator,
                    builder: this.builder,
                    globalContext: globalAbilityContext,
                    onReady: {
                        controllerParam: Controller => this.controller = controllerParam
                    }
                )
            }.height(80.percent)

            // 控制器操作类
            Column() {
                Row() {
                    Button("Show").onClick(
                        {
                            evt =>
                            if (let Some(originBuilder) <- originBuilder) {
                                this.builder = originBuilder
                            }

                            if (let Some(controller) <- this.controller) {
                                controller.show()
                            }
                        }
                    )
                    Button("remove").onClick(
                        {
                        evt => if (let Some(controller) <- this.controller) {
                            controller.remove()
                        }
                    })
                    Button("showPreviewPage").onClick(
                        {
                        evt => if (let Some(controller) <- this.controller) {
                            controller.showPreviewPage()
                        }
                    })
                }

                Row() {
                    Text("pageIndex:")
                    TextInput(placeholder: "please input page index").layoutWeight(1).setType(InputType.Number).onChange(
                        {
                        value: String => this.specialIndex = Int64.parse(value)
                    })
                }.margin(left: 10)

                Row() {
                    Button("showSpecialPage").onClick(
                        {
                        evt => if (let Some(controller) <- this.controller) {
                            controller.showPage(this.specialIndex)
                        }
                    })
                    Button("resetLabel").onClick(
                        {
                        evt => if (let Some(controller) <- this.controller) {
                            controller.resetLabel()
                        }
                    })
                    Button("resetLabel2").onClick(
                        {
                        evt => if (let Some(controller) <- this.controller) {
                            if (let Some(builder) <- this.builder) {
                                controller.resetLabel(label: builder.getLabel())
                            }
                        }
                    })
                }
            }.alignItems(HorizontalAlign.Start).layoutWeight(1).width(100.percent)
        }
    }

    @Builder
    private func currentHLIndicator() {}

    @Builder
    private func BaseComponent() {
        Scroll() {
            Column(5) {
                Button("首页").onClick({
                    evt => Router.back()
                }).alignSelf(ItemAlign.Start)

                //组件builder配置
                GuideBuilderConfiguration()

                // GuidePage配置项
                GuidePageConfiguration()
            }.alignItems(HorizontalAlign.Start).width(100.percent)
        }
    }
}

@Component
class GuideBuilderConfiguration {
    @State
    var labelName: String = ""
    @State
    var showGuideCount: Int64 = 0
    @State
    var isAlwaysShowGuide: Bool = true
    @State
    var isSetGuideChangeListener: Bool = false
    @State
    var isSetPageChangeListener: Bool = false
    @Consume
    var guideVisibleStateListener: OnGuideChangedListener
    @Consume
    var pageChangeListener: OnPageChangedListener
    @Consume
    var enterAnimation: AnimatorOptions
    @Consume
    var exitAnimation: AnimatorOptions
    @Consume
    var clickListener: OnClickListener
    @Consume
    var drewListener: OnHighLightDrewListener
    func build() {
        Column() {
            Text("HighLightGuideBuilder配置项").margin(top: 10)
            Row() {
                Text("label:").id("label")
                TextInput(placeholder: "please input guide label").layoutWeight(1).onChange(
                    {
                    value: String => this.labelName = value
                })
            }.margin(top: 5)

            Row() {
                Text("showCounts:")
                TextInput(placeholder: "please input guide show counts").setType(InputType.Number).layoutWeight(1).
                    onChange({
                    value: String => this.showGuideCount = Int64.parse(value)
                })
            }.margin(top: 5)

            Row() {
                Text("alwaysShowGuide:")
                Checkbox(name: "isAlwaysShowGuide", group: "alwaysShow").select(this.isAlwaysShowGuide).onChange(
                    {
                    value: Bool => this.isAlwaysShowGuide = value
                })
            }

            Row() {
                Text("guideChangeListener:")
                Checkbox(name: "guideChangeListener", group: "guideChangeListener").select(
                    this.isSetGuideChangeListener).onChange({
                    value: Bool => this.isSetGuideChangeListener = value
                })
            }

            Row() {
                Text("pageChangeListener:")
                Checkbox(name: "pageChangeListener", group: "pageChangeListener").select(this.isSetPageChangeListener).
                    onChange({
                    value: Bool => this.isSetPageChangeListener = value
                })
            }

            Row() {
                Button("创建Builder").id("CreateBuilder").onClick(
                    {
                    evt => originBuilder = HighLightGuideBuilder().setLabel(this.labelName).setShowCounts(
                        this.showGuideCount).alwaysShow(this.isAlwaysShowGuide).setOnGuideChangedListener(
                        if (this.isSetGuideChangeListener) {
                        this.guideVisibleStateListener
                    } else {
                        None
                    }).setOnPageChangedListener(if (this.isSetPageChangeListener) {
                        this.pageChangeListener
                    } else {
                        None
                    })
                })
            }

            Divider().width(100.percent).height(2.px)
        }.margin(left: 10).alignItems(HorizontalAlign.Start)
    }
}

@Component
class GuidePageConfiguration {
    @Consume
    var guideVisibleStateListener: OnGuideChangedListener
    @Consume
    var pageChangeListener: OnPageChangedListener
    @Consume
    var enterAnimation: AnimatorOptions
    @Consume
    var exitAnimation: AnimatorOptions
    @Consume
    var clickListener: OnClickListener
    @Consume
    var drewListener: OnHighLightDrewListener
    @State
    var maskColor: UInt32 = 0xb2000000
    @State
    var isEverywhereCancelable: Bool = true
    @State
    var isUseEnterAnimation: Bool = false
    @State
    var isUseExitAnimation: Bool = false
    @State
    var isSetHighLightIndicator: Bool = false
    @State
    var checkedRadioName: String = "Type1"
    @State
    var componentId: String = ""
    @State
    var shapeType: HighLightShape = HighLightShape.RECTANGLE
    @State
    var highLightPadding: Float64 = 0.0
    @State
    var round: Float64 = 0.0
    @State
    var left: Float64 = 0.0
    @State
    var top: Float64 = 0.0
    @State
    var right: Float64 = 0.0
    @State
    var bottom: Float64 = 0.0
    @State
    var isSetClickListener: Bool = false
    @State
    var isSetOnHLDrewListener: Bool = false
    @State
    var isFetchLocationEveryTime: Bool = false
    private var guidePage: ?GuidePage = None

    func build() {
        Column() {
            Text("GuidePage配置项").margin(left: 10, top: 10)
            Row() {
                Text("蒙版背景色：")
                TextInput(text: "0xb2000000", placeholder: "please input background color,forExample:0x000000").
                    layoutWeight(1).onChange({
                    value => this.maskColor = UInt32.parse(value)
                })
            }.margin(left: 10)

            Row() {
                Text("everywhereCancelable:")
                Checkbox(name: "everywhereCancelable", group: "everywhereCancelable").select(true).onChange(
                    {
                    value: Bool => this.isEverywhereCancelable = value
                })
            }.margin(left: 10)

            Row() {
                Text("enterAnimation:")
                Checkbox(name: "enterAnimation", group: "enterAnimation").select(false).onChange(
                    {
                    value: Bool => this.isUseEnterAnimation = value
                })
            }.margin(left: 10)

            Row() {
                Text("exitAnimation:")
                Checkbox(name: "exitAnimation", group: "exitAnimation").select(false).onChange(
                    {
                    value: Bool => this.isUseExitAnimation = value
                })
            }.margin(left: 10)

            Row() {
                Text("setHighLightIndicator:")
                Checkbox(name: "setHighLightIndicator", group: "setHighLightIndicator").select(false).onChange(
                    {
                    value: Bool => this.isSetHighLightIndicator = value
                })
            }.margin(left: 10)

            Text("highLight function type").margin(left: 10, top: 10)

            AddHighLightFunctionType(checkedRadioName: this.checkedRadioName)

            if (this.checkedRadioName == "Type1") {
                AddHighLightType1(componentId: this.componentId)
            }
            if (this.checkedRadioName == "Type2") {
                AddHighLightType2(componentId: this.componentId, shapeType: this.shapeType)
            }
            if (this.checkedRadioName == "Type3") {
                AddHighLightType3(
                    componentId: this.componentId,
                    shapeType: this.shapeType,
                    highLightPadding: this.highLightPadding
                )
            }
            if (this.checkedRadioName == "Type4") {
                AddHighLightType4(
                    componentId: this.componentId,
                    shapeType: this.shapeType,
                    round: this.round,
                    highLightPadding: this.highLightPadding
                )
            }
            if (this.checkedRadioName == "Type5") {
                AddHighLightType5(left: this.left, top: this.top, right: this.right, bottom: this.bottom)
            }
            if (this.checkedRadioName == "Type6") {
                AddHighLightType6(
                    left: this.left,
                    top: this.top,
                    right: this.right,
                    bottom: this.bottom,
                    shapeType: this.shapeType
                )
            }
            if (this.checkedRadioName == "Type7") {
                AddHighLightType7(
                    left: this.left,
                    top: this.top,
                    right: this.right,
                    bottom: this.bottom,
                    shapeType: this.shapeType,
                    round: this.round
                )
            }
            if (this.checkedRadioName == "Type8") {
                AddHighLightType8(
                    componentId: this.componentId,
                    isSetClickListener: this.isSetClickListener,
                    isSetOnHLDrewListener: this.isSetOnHLDrewListener,
                    isFetchLocationEveryTime: this.isFetchLocationEveryTime
                )
            }
            if (this.checkedRadioName == "Type9") {
                AddHighLightType9(
                    componentId: this.componentId,
                    shapeType: this.shapeType,
                    isSetClickListener: this.isSetClickListener,
                    isSetOnHLDrewListener: this.isSetOnHLDrewListener,
                    isFetchLocationEveryTime: this.isFetchLocationEveryTime
                )
            }
            if (this.checkedRadioName == "Type10") {
                AddHighLightType10(
                    componentId: this.componentId,
                    shapeType: this.shapeType,
                    round: this.round,
                    highLightPadding: this.highLightPadding,
                    isSetClickListener: this.isSetClickListener,
                    isSetOnHLDrewListener: this.isSetOnHLDrewListener,
                    isFetchLocationEveryTime: this.isFetchLocationEveryTime
                )
            }
            if (this.checkedRadioName == "Type11") {
                AddHighLightType11(
                    left: this.left,
                    top: this.top,
                    right: this.right,
                    bottom: this.bottom,
                    isSetClickListener: this.isSetClickListener,
                    isSetOnHLDrewListener: this.isSetOnHLDrewListener,
                    isFetchLocationEveryTime: this.isFetchLocationEveryTime
                )
            }
            if (this.checkedRadioName == "Type12") {
                AddHighLightType12(
                    left: this.left,
                    top: this.top,
                    right: this.right,
                    bottom: this.bottom,
                    shapeType: this.shapeType,
                    isSetClickListener: this.isSetClickListener,
                    isSetOnHLDrewListener: this.isSetOnHLDrewListener,
                    isFetchLocationEveryTime: this.isFetchLocationEveryTime
                )
            }
            if (this.checkedRadioName == "Type13") {
                AddHighLightType13(
                    left: this.left,
                    top: this.top,
                    right: this.right,
                    bottom: this.bottom,
                    shapeType: this.shapeType,
                    round: this.round,
                    isSetClickListener: this.isSetClickListener,
                    isSetOnHLDrewListener: this.isSetOnHLDrewListener,
                    isFetchLocationEveryTime: this.isFetchLocationEveryTime
                )
            }
            Row() {
                Button("Add Guide Page").onClick(
                    {
                        evt =>
                        this.guidePage = GuidePage.newInstance().setBackgroundColor(this.maskColor).
                            setEverywhereCancelable(this.isEverywhereCancelable).setEnterAnimation(
                            if (this.isUseEnterAnimation) {
                            this.enterAnimation
                        } else {
                            Option<AnimatorOptions>.None
                        }).setExitAnimation(
                            if (this.isUseExitAnimation) {
                            this.exitAnimation
                        } else {
                            Option<AnimatorOptions>.None
                        }).setHighLightIndicator(
                            if (this.isSetHighLightIndicator) {
                            this.SimpleIndicator
                        } else {
                            Option<(CustomView) -> ViewBuilder>.None
                        })

                        // 添加高亮区域
                        this.addHighLight()
                        if (this.guidePage.isNone()) {
                            Hilog.info(0x0000, "HighLightGuide Demo",
                                "The guide page has no high light area or component.")
                        }
                        if (let Some(originBuilder) <- originBuilder) {
                            if (let Some(guidePage) <- this.guidePage) {
                                originBuilder.addGuidePage(guidePage)
                            }
                        }
                    }
                )
                Button("Add High Light").id("AddHighLight").onClick(
                    {
                        evt =>
                        if (this.guidePage.isNone()) {
                            return
                        }
                        this.addHighLight()
                    }
                )
            }.margin(left: 10)

            Divider().margin(top: 10).width(100.percent).height(2.px)
        }.alignItems(HorizontalAlign.Start)
    }

    /**
     * 添加高亮图标
     */
    private func addHighLight(): Unit {
        if (this.guidePage.isNone()) {
            return
        }
        match (this.checkedRadioName) {
            case "Type1" => this.guidePage.getOrThrow().addHighLight(this.componentId)

            case "Type2" => this.guidePage.getOrThrow().addHighLight(this.componentId, shape: this.shapeType)

            case "Type3" => this.guidePage.getOrThrow().addHighLight(this.componentId, shape: this.shapeType,
                padding: this.highLightPadding)

            case "Type4" => this.guidePage.getOrThrow().addHighLight(this.componentId, shape: this.shapeType,
                round: this.round, padding: this.highLightPadding)

            case "Type5" =>
                let rectFValidityType5 = this.checkRectFValidity(this.left, this.top, this.right, this.bottom)
                if (!rectFValidityType5) {
                    PromptAction.showToast(
                        message: "Please ensure that the coordinates are correct. The value of left must be less than that of right," +
                        " and the value of top must be less than that of bottom.")
                    return
                }
                this.guidePage.getOrThrow().addHighLight(
                    RectF(this.left, top: this.top, right: this.right, bottom: this.bottom))

            case "Type6" =>
                let rectFValidityType6 = this.checkRectFValidity(this.left, this.top, this.right, this.bottom)
                if (!rectFValidityType6) {
                    PromptAction.showToast(
                        message: "Please ensure that the coordinates are correct. The value of left must be less than that of right," +
                        " and the value of top must be less than that of bottom.")
                    return
                }
                this.guidePage.getOrThrow().addHighLight(
                    RectF(this.left, top: this.top, right: this.right, bottom: this.bottom), shape: this.shapeType)

            case "Type7" =>
                let rectFValidityType7 = this.checkRectFValidity(this.left, this.top, this.right, this.bottom)
                if (!rectFValidityType7) {
                    PromptAction.showToast(
                        message: "Please ensure that the coordinates are correct. The value of left must be less than that of right," +
                        " and the value of top must be less than that of bottom.")
                    return
                }
                this.guidePage.getOrThrow().addHighLight(
                    RectF(this.left, top: this.top, right: this.right, bottom: this.bottom), shape: this.shapeType,
                    round: this.round)

            case "Type8" => this.guidePage.getOrThrow().addHighLightWithOptions(
                this.componentId,
                options: HighLightOptionsBuilder().setOnClickListener(
                    if (this.isSetClickListener) {
                    this.clickListener
                } else {
                    None
                }).setOnHighLightDrewListener(if (this.isSetOnHLDrewListener) {
                    this.drewListener
                } else {
                    None
                }).isFetchLocationEveryTime(this.isFetchLocationEveryTime).build()
            )

            case "Type9" => this.guidePage.getOrThrow().addHighLightWithOptions(this.componentId, shape: this.shapeType,
                options: HighLightOptionsBuilder().setOnClickListener(
                if (this.isSetClickListener) {
                this.clickListener
            } else {
                None
            }).setOnHighLightDrewListener(if (this.isSetOnHLDrewListener) {
                this.drewListener
            } else {
                None
            }).isFetchLocationEveryTime(this.isFetchLocationEveryTime).build())

            case "Type10" => this.guidePage.getOrThrow().addHighLightWithOptions(this.componentId, shape: this.shapeType,
                round: this.round, padding: this.highLightPadding,
                options: HighLightOptionsBuilder().setOnClickListener(
                if (this.isSetClickListener) {
                this.clickListener
            } else {
                None
            }).setOnHighLightDrewListener(if (this.isSetOnHLDrewListener) {
                this.drewListener
            } else {
                None
            }).isFetchLocationEveryTime(this.isFetchLocationEveryTime).build())

            case "Type11" =>
                let rectFValidityType11 = this.checkRectFValidity(this.left, this.top, this.right, this.bottom)
                if (!rectFValidityType11) {
                    PromptAction.showToast(
                        message: "Please ensure that the coordinates are correct. The value of left must be less than that of right," +
                        " and the value of top must be less than that of bottom.")
                    return
                }
                this.guidePage.getOrThrow().addHighLightWithOptions(
                    RectF(this.left, top: this.top, right: this.right, bottom: this.bottom),
                    options: HighLightOptionsBuilder().setOnClickListener(
                        if (this.isSetClickListener) {
                        this.clickListener
                    } else {
                        None
                    }).setOnHighLightDrewListener(if (this.isSetOnHLDrewListener) {
                        this.drewListener
                    } else {
                        None
                    }).isFetchLocationEveryTime(this.isFetchLocationEveryTime).build()
                )

            case "Type12" =>
                let rectFValidityType12 = this.checkRectFValidity(this.left, this.top, this.right, this.bottom)
                if (!rectFValidityType12) {
                    PromptAction.showToast(
                        message: "Please ensure that the coordinates are correct. The value of left must be less than that of right," +
                        " and the value of top must be less than that of bottom.")
                    return
                }
                this.guidePage.getOrThrow().addHighLightWithOptions(
                    RectF(this.left, top: this.top, right: this.right, bottom: this.bottom),
                    shape: this.shapeType,
                    options: HighLightOptionsBuilder().setOnClickListener(
                        if (this.isSetClickListener) {
                        this.clickListener
                    } else {
                        None
                    }).setOnHighLightDrewListener(if (this.isSetOnHLDrewListener) {
                        this.drewListener
                    } else {
                        None
                    }).isFetchLocationEveryTime(this.isFetchLocationEveryTime).build()
                )

            case "Type13" =>
                let rectFValidityType13 = this.checkRectFValidity(this.left, this.top, this.right, this.bottom)
                if (!rectFValidityType13) {
                    PromptAction.showToast(
                        message: "Please ensure that the coordinates are correct. The value of left must be less than that of right," +
                        " and the value of top must be less than that of bottom.")
                    return
                }
                this.guidePage.getOrThrow().addHighLightWithOptions(
                    RectF(this.left, top: this.top, right: this.right, bottom: this.bottom),
                    shape: this.shapeType,
                    round: this.round,
                    options: HighLightOptionsBuilder().setOnClickListener(
                        if (this.isSetClickListener) {
                        this.clickListener
                    } else {
                        None
                    }).setOnHighLightDrewListener(if (this.isSetOnHLDrewListener) {
                        this.drewListener
                    } else {
                        None
                    }).isFetchLocationEveryTime(this.isFetchLocationEveryTime).build()
                )

            case _ => ()
        }
    }

    /**
     * 检查高亮区域坐标有效性
     * @param left 高亮区域左上角x坐标
     * @param top 高亮区域左上角y坐标
     * @param right 高亮区域右下角x坐标
     * @param bottom 高亮区域右下角y坐标
     * @returns 坐标是否有效
     */
    private func checkRectFValidity(left: Float64, top: Float64, right: Float64, bottom: Float64): Bool {
        if (right < left || bottom < top) {
            return false
        } else {
            return true
        }
    }

    @Builder
    private func SimpleIndicator() {
        Image(@r(app.media.icon)).width(300.px).height(300.px).position(x: 50, y: 300)
    }
}

@Component
class AddHighLightFunctionType {
    @Link
    var checkedRadioName: String

    func build() {
        Column() {
            Row() {
                Column() {
                    Text("Type1")
                    Radio(value: "Type1", group: "HighLightType").checked(true).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type1"
                        }
                    })
                }.layoutWeight(1).id("Type1")

                Column() {
                    Text("Type2")
                    Radio(value: "Type2", group: "HighLightType").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type2"
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("Type3")
                    Radio(value: "Type3", group: "HighLightType").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type3"
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("Type4")
                    Radio(value: "Type4", group: "HighLightType").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type4"
                        }
                    })
                }.layoutWeight(1)
            }

            Row() {
                Column() {
                    Text("Type5")
                    Radio(value: "Type5", group: "HighLightType").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type5"
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("Type6")
                    Radio(value: "Type6", group: "HighLightType").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type6"
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("Type7")
                    Radio(value: "Type7", group: "HighLightType").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type7"
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("Type8")
                    Radio(value: "Type8", group: "HighLightType").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type8"
                        }
                    })
                }.layoutWeight(1)
            }

            Row() {
                Column() {
                    Text("Type9")
                    Radio(value: "Type9", group: "HighLightType").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type9"
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("Type10")
                    Radio(value: "Type10", group: "HighLightType").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type10"
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("Type11")
                    Radio(value: "Type11", group: "HighLightType").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type11"
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("Type12")
                    Radio(value: "Type12", group: "HighLightType").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type12"
                        }
                    })
                }.layoutWeight(1)
            }

            Row() {
                Column() {
                    Text("Type13")
                    Radio(value: "Type13", group: "HighLightType").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type13"
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("Type14")
                    Radio(value: "Type14", group: "HighLightType").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type14"
                        }
                    })
                }.layoutWeight(1).visibility(Visibility.Hidden)

                Column() {
                    Text("Type15")
                    Radio(value: "Type15", group: "HighLightType").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type15"
                        }
                    })
                }.layoutWeight(1).visibility(Visibility.Hidden)

                Column() {
                    Text("Type16")
                    Radio(value: "Type16", group: "HighLightType").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.checkedRadioName = "Type16"
                        }
                    })
                }.layoutWeight(1).visibility(Visibility.Hidden)
            }
        }.margin(top: 10).alignItems(HorizontalAlign.Start)
    }
}

@Component
class AddHighLightType1 {
    @Link
    var componentId: String

    func build() {
        Column() {
            Text("Type1:Exist id: label,CreateBuilder,Type1,AddHighLight")
            Row() {
                Text("ComponentId:")
                TextInput(placeholder: "please input component id").layoutWeight(1).onChange(
                    {
                    value: String => this.componentId = value
                })
            }
        }.border(width: 2.px, color: Color(0x82000000)).onDisAppear({
            => this.componentId = ""
        })
    }
}

@Component
class AddHighLightType2 {
    @Link
    var componentId: String
    @Link
    var shapeType: HighLightShape

    func build() {
        Column() {
            Text("Type2:Exist id: label,CreateBuilder,Type1,AddHighLight")
            Row() {
                Text("ComponentId:")
                TextInput(placeholder: "please input component id").layoutWeight(1).onChange(
                    {
                    value: String => this.componentId = value
                })
            }

            Row() {
                Text("shape:").layoutWeight(1)
                Column() {
                    Text("矩形")
                    Radio(value: "radio1", group: "Type2").checked(true).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.RECTANGLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆")
                    Radio(value: "radio2", group: "Type2").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.CIRCLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("椭圆")
                    Radio(value: "radio3", group: "Type2").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.OVAL
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆角矩形")
                    Radio(value: "radio4", group: "Type2").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.ROUND_RECTANGLE
                        }
                    })
                }.layoutWeight(1)
            }
        }.border(width: 2.px, color: Color(0x82000000)).onDisAppear(
            {
                =>
                this.componentId = ""
                this.shapeType = HighLightShape.RECTANGLE
            }
        )
    }
}

@Component
class AddHighLightType3 {
    @Link
    var componentId: String
    @Link
    var shapeType: HighLightShape
    @Link
    var highLightPadding: Float64

    func build() {
        Column() {
            Text("Type3: Exist id: label,CreateBuilder,Type1,AddHighLight")
            Row() {
                Text("ComponentId:")
                TextInput(placeholder: "please input component id").layoutWeight(1).onChange(
                    {
                    value: String => this.componentId = value
                })
            }

            Row() {
                Text("shape:").layoutWeight(1)
                Column() {
                    Text("矩形")
                    Radio(value: "radio1", group: "Type3").checked(true).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.RECTANGLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆")
                    Radio(value: "radio2", group: "Type3").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.CIRCLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("椭圆")
                    Radio(value: "radio3", group: "Type3").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.OVAL
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆角矩形")
                    Radio(value: "radio4", group: "Type3").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.ROUND_RECTANGLE
                        }
                    })
                }.layoutWeight(1)
            }

            Row() {
                Text("padding:")
                TextInput(placeholder: "please input padding").layoutWeight(1).setType(InputType.Number).onChange(
                    {
                    value: String => this.highLightPadding = Float64.parse(value)
                })
            }
        }.border(width: 2.px, color: Color(0x82000000)).onDisAppear(
            {
                =>
                this.componentId = ""
                this.shapeType = HighLightShape.RECTANGLE
                this.highLightPadding = 0.0
            }
        )
    }
}

@Component
class AddHighLightType4 {
    @Link
    var componentId: String
    @Link
    var shapeType: HighLightShape
    @Link
    var round: Float64
    @Link
    var highLightPadding: Float64

    func build() {
        Column() {
            Text("Type4:Exist id: label,CreateBuilder,Type1,AddHighLight")
            Row() {
                Text("ComponentId:")
                TextInput(placeholder: "please input component id").layoutWeight(1).onChange(
                    {
                    value: String => this.componentId = value
                })
            }

            Row() {
                Text("shape:").layoutWeight(1)
                Column() {
                    Text("矩形")
                    Radio(value: "radio1", group: "Type4").checked(true).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.RECTANGLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆")
                    Radio(value: "radio2", group: "Type4").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.CIRCLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("椭圆")
                    Radio(value: "radio3", group: "Type4").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.OVAL
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆角矩形")
                    Radio(value: "radio4", group: "Type4").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.ROUND_RECTANGLE
                        }
                    })
                }.layoutWeight(1)
            }

            Row() {
                Text("round:")
                TextInput(placeholder: "please input round").layoutWeight(1).setType(InputType.Number).onChange(
                    {
                    value: String => this.round = Float64.parse(value)
                })
            }

            Row() {
                Text("padding:")
                TextInput(placeholder: "please input padding").layoutWeight(1).setType(InputType.Number).onChange(
                    {
                    value: String => this.highLightPadding = Float64.parse(value)
                })
            }
        }.border(width: 2.px, color: Color(0x82000000)).onDisAppear(
            {
                =>
                this.componentId = ""
                this.shapeType = HighLightShape.RECTANGLE
                this.round = 0.0
                this.highLightPadding = 0.0
            }
        )
    }
}

@Component
class AddHighLightType5 {
    @Link
    var left: Float64
    @Link
    var top: Float64
    @Link
    var right: Float64
    @Link
    var bottom: Float64

    func build() {
        Column() {
            Text("Type5:RectF: Coordinates must meet the following requirements: left <= right, top <= bottom.")
            Row() {
                Text("left:")
                TextInput(placeholder: "please input left coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.left = Float64.parse(value)
                })
            }

            Row() {
                Text("top:")
                TextInput(placeholder: "please input top coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.top = Float64.parse(value)
                })
            }

            Row() {
                Text("right:")
                TextInput(placeholder: "please input right coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.right = Float64.parse(value)
                })
            }

            Row() {
                Text("bottom")
                TextInput(placeholder: "please input bottom coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.bottom = Float64.parse(value)
                })
            }
        }.alignItems(HorizontalAlign.Start).border(width: 2.px, color: Color(0x82000000)).onDisAppear(
            {
                =>
                this.left = 0.0
                this.top = 0.0
                this.right = 0.0
                this.bottom = 0.0
            }
        )
    }
}

@Component
class AddHighLightType6 {
    @Link
    var left: Float64
    @Link
    var top: Float64
    @Link
    var right: Float64
    @Link
    var bottom: Float64
    @Link
    var shapeType: HighLightShape

    func build() {
        Column() {
            Text("Type6: RectF: Coordinates must meet the following requirements: left <= right, top <= bottom.")
            Row() {
                Text("left:")
                TextInput(placeholder: "please input left coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.left = Float64.parse(value)
                })
            }

            Row() {
                Text("top:")
                TextInput(placeholder: "please input top coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.top = Float64.parse(value)
                })
            }

            Row() {
                Text("right:")
                TextInput(placeholder: "please input right coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.right = Float64.parse(value)
                })
            }

            Row() {
                Text("bottom")
                TextInput(placeholder: "please input bottom coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.bottom = Float64.parse(value)
                })
            }

            Row() {
                Text("shape:").layoutWeight(1)
                Column() {
                    Text("矩形")
                    Radio(value: "radio1", group: "Type6").checked(true).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.RECTANGLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆")
                    Radio(value: "radio2", group: "Type6").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.CIRCLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("椭圆")
                    Radio(value: "radio3", group: "Type6").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.OVAL
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆角矩形")
                    Radio(value: "radio4", group: "Type6").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.ROUND_RECTANGLE
                        }
                    })
                }.layoutWeight(1)
            }
        }.alignItems(HorizontalAlign.Start).border(width: 2.px, color: Color(0x82000000)).onDisAppear(
            {
                =>
                this.left = 0.0
                this.top = 0.0
                this.right = 0.0
                this.bottom = 0.0
                this.shapeType = HighLightShape.RECTANGLE
            }
        )
    }
}

@Component
class AddHighLightType7 {
    @Link
    var left: Float64
    @Link
    var top: Float64
    @Link
    var right: Float64
    @Link
    var bottom: Float64
    @Link
    var shapeType: HighLightShape
    @Link
    var round: Float64

    func build() {
        Column() {
            Text("Type7:RectF: Coordinates must meet the following requirements: left <= right, top <= bottom.")
            Row() {
                Text("left:")
                TextInput(placeholder: "please input left coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.left = Float64.parse(value)
                })
            }

            Row() {
                Text("top:")
                TextInput(placeholder: "please input top coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.top = Float64.parse(value)
                })
            }

            Row() {
                Text("right:")
                TextInput(placeholder: "please input right coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.right = Float64.parse(value)
                })
            }

            Row() {
                Text("bottom")
                TextInput(placeholder: "please input bottom coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.bottom = Float64.parse(value)
                })
            }

            Row() {
                Text("shape:").layoutWeight(1)
                Column() {
                    Text("矩形")
                    Radio(value: "radio1", group: "Type6").checked(true).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.RECTANGLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆")
                    Radio(value: "radio2", group: "Type6").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.CIRCLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("椭圆")
                    Radio(value: "radio3", group: "Type6").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.OVAL
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆角矩形")
                    Radio(value: "radio4", group: "Type6").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.ROUND_RECTANGLE
                        }
                    })
                }.layoutWeight(1)
            }

            Row() {
                Text("round:")
                TextInput(placeholder: "please input round").layoutWeight(1).setType(InputType.Number).onChange(
                    {
                    value: String => this.round = Float64.parse(value)
                })
            }
        }.alignItems(HorizontalAlign.Start).border(width: 2.px, color: Color(0x82000000)).onDisAppear(
            {
                =>
                this.left = 0.0
                this.top = 0.0
                this.right = 0.0
                this.bottom = 0.0
                this.shapeType = HighLightShape.RECTANGLE
                this.round = 0.0
            }
        )
    }
}

@Component
class AddHighLightType8 {
    @Link
    var componentId: String
    @Link
    var isSetClickListener: Bool
    @Link
    var isSetOnHLDrewListener: Bool
    @Link
    var isFetchLocationEveryTime: Bool

    func build() {
        Column() {
            Text("Type8:Exist id: label,CreateBuilder,Type1,AddHighLight")
            Row() {
                Text("ComponentId:")
                TextInput(placeholder: "please input component id").layoutWeight(1).onChange(
                    {
                    value: String => this.componentId = value
                })
            }

            Row() {
                Text("setOnClickListener:")
                Checkbox(name: "setOnClickListener", group: "Type8_setOnClickListener").select(false).onChange(
                    {
                    value: Bool => this.isSetClickListener = value
                })
            }

            Row() {
                Text("setOnHighLightDrewListener:")
                Checkbox(name: "setOnHighLightDrewListener", group: "Type8_setOnHighLightDrewListener").select(false).
                    onChange({
                    value: Bool => this.isSetOnHLDrewListener = value
                })
            }

            Row() {
                Text("isFetchLocationEveryTime:")
                Checkbox(name: "isFetchLocationEveryTime", group: "Type8_isFetchLocationEveryTime").select(false).
                    onChange({
                    value: Bool => this.isFetchLocationEveryTime = value
                })
            }
        }.alignItems(HorizontalAlign.Start).border(width: 2.px, color: Color(0x82000000)).onDisAppear(
            {
                =>
                this.componentId = ""
                this.isSetClickListener = false
                this.isSetOnHLDrewListener = false
                this.isFetchLocationEveryTime = false
            }
        )
    }
}

@Component
class AddHighLightType9 {
    @Link
    var componentId: String
    @Link
    var shapeType: HighLightShape
    @Link
    var isSetClickListener: Bool
    @Link
    var isSetOnHLDrewListener: Bool
    @Link
    var isFetchLocationEveryTime: Bool

    func build() {
        Column() {
            Text("Type9:Exist id: label,CreateBuilder,Type1,AddHighLight")
            Row() {
                Text("ComponentId:")
                TextInput(placeholder: "please input component id").layoutWeight(1).onChange(
                    {
                    value: String => this.componentId = value
                })
            }

            Row() {
                Text("shape:").layoutWeight(1)
                Column() {
                    Text("矩形")
                    Radio(value: "radio1", group: "Type9").checked(true).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.RECTANGLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆")
                    Radio(value: "radio2", group: "Type9").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.CIRCLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("椭圆")
                    Radio(value: "radio3", group: "Type9").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.OVAL
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆角矩形")
                    Radio(value: "radio4", group: "Type9").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.ROUND_RECTANGLE
                        }
                    })
                }.layoutWeight(1)
            }

            Row() {
                Text("setOnClickListener:")
                Checkbox(name: "setOnClickListener", group: "Type9_setOnClickListener").select(false).onChange(
                    {
                    value: Bool => this.isSetClickListener = value
                })
            }

            Row() {
                Text("setOnHighLightDrewListener:")
                Checkbox(name: "setOnHighLightDrewListener", group: "Type9_setOnHighLightDrewListener").select(false).
                    onChange({
                    value: Bool => this.isSetOnHLDrewListener = value
                })
            }

            Row() {
                Text("isFetchLocationEveryTime:")
                Checkbox(name: "isFetchLocationEveryTime", group: "Type9_isFetchLocationEveryTime").select(false).
                    onChange({
                    value: Bool => this.isFetchLocationEveryTime = value
                })
            }
        }.alignItems(HorizontalAlign.Start).border(width: 2.px, color: Color(0x82000000)).onDisAppear(
            {
                =>
                this.componentId = ""
                this.shapeType = HighLightShape.RECTANGLE
                this.isSetClickListener = false
                this.isSetOnHLDrewListener = false
                this.isFetchLocationEveryTime = false
            }
        )
    }
}

@Component
class AddHighLightType10 {
    @Link
    var componentId: String
    @Link
    var shapeType: HighLightShape
    @Link
    var round: Float64
    @Link
    var highLightPadding: Float64
    @Link
    var isSetClickListener: Bool
    @Link
    var isSetOnHLDrewListener: Bool
    @Link
    var isFetchLocationEveryTime: Bool

    func build() {
        Column() {
            Text("Type10:Exist id: label,CreateBuilder,Type1,AddHighLight")
            Row() {
                Text("ComponentId:")
                TextInput(placeholder: "please input component id").layoutWeight(1).onChange(
                    {
                    value: String => this.componentId = value
                })
            }

            Row() {
                Text("shape:").layoutWeight(1)
                Column() {
                    Text("矩形")
                    Radio(value: "radio1", group: "Type10").checked(true).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.RECTANGLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆")
                    Radio(value: "radio2", group: "Type10").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.CIRCLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("椭圆")
                    Radio(value: "radio3", group: "Type10").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.OVAL
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆角矩形")
                    Radio(value: "radio4", group: "Type10").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.ROUND_RECTANGLE
                        }
                    })
                }.layoutWeight(1)
            }

            Row() {
                Text("round:")
                TextInput(placeholder: "please input round").layoutWeight(1).setType(InputType.Number).onChange(
                    {
                    value: String => this.round = Float64.parse(value)
                })
            }

            Row() {
                Text("padding:")
                TextInput(placeholder: "please input padding").layoutWeight(1).setType(InputType.Number).onChange(
                    {
                    value: String => this.highLightPadding = Float64.parse(value)
                })
            }

            Row() {
                Text("setOnClickListener:")
                Checkbox(name: "setOnClickListener", group: "Type10_setOnClickListener").select(false).onChange(
                    {
                    value: Bool => this.isSetClickListener = value
                })
            }

            Row() {
                Text("setOnHighLightDrewListener:")
                Checkbox(name: "setOnHighLightDrewListener", group: "Type10_setOnHighLightDrewListener").select(false).
                    onChange({
                    value: Bool => this.isSetOnHLDrewListener = value
                })
            }

            Row() {
                Text("isFetchLocationEveryTime:")
                Checkbox(name: "isFetchLocationEveryTime", group: "Type10_isFetchLocationEveryTime").select(false).
                    onChange({
                    value: Bool => this.isFetchLocationEveryTime = value
                })
            }
        }.alignItems(HorizontalAlign.Start).border(width: 2.px, color: Color(0x82000000)).onDisAppear(
            {
                =>
                this.componentId = ""
                this.shapeType = HighLightShape.RECTANGLE
                this.isSetClickListener = false
                this.isSetOnHLDrewListener = false
                this.isFetchLocationEveryTime = false
            }
        )
    }
}

@Component
class AddHighLightType11 {
    @Link
    var left: Float64
    @Link
    var top: Float64
    @Link
    var right: Float64
    @Link
    var bottom: Float64
    @Link
    var isSetClickListener: Bool
    @Link
    var isSetOnHLDrewListener: Bool
    @Link
    var isFetchLocationEveryTime: Bool

    func build() {
        Column() {
            Text("Type11:RectF: Coordinates must meet the following requirements: left <= right, top <= bottom.")
            Row() {
                Text("left:")
                TextInput(placeholder: "please input left coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.left = Float64.parse(value)
                })
            }

            Row() {
                Text("top:")
                TextInput(placeholder: "please input top coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.top = Float64.parse(value)
                })
            }

            Row() {
                Text("right:")
                TextInput(placeholder: "please input right coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.right = Float64.parse(value)
                })
            }

            Row() {
                Text("bottom")
                TextInput(placeholder: "please input bottom coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.bottom = Float64.parse(value)
                })
            }

            Row() {
                Text("setOnClickListener:")
                Checkbox(name: "setOnClickListener", group: "Type11_setOnClickListener").select(false).onChange(
                    {
                    value: Bool => this.isSetClickListener = value
                })
            }

            Row() {
                Text("setOnHighLightDrewListener:")
                Checkbox(name: "setOnHighLightDrewListener", group: "Type11_setOnHighLightDrewListener").select(false).
                    onChange({
                    value: Bool => this.isSetOnHLDrewListener = value
                })
            }

            Row() {
                Text("isFetchLocationEveryTime:")
                Checkbox(name: "isFetchLocationEveryTime", group: "Type11_isFetchLocationEveryTime").select(false).
                    onChange({
                    value: Bool => this.isFetchLocationEveryTime = value
                })
            }
        }.alignItems(HorizontalAlign.Start).border(width: 2.px, color: Color(0x82000000)).onDisAppear(
            {
                =>
                this.left = 0.0
                this.top = 0.0
                this.right = 0.0
                this.bottom = 0.0
                this.isSetClickListener = false
                this.isSetOnHLDrewListener = false
                this.isFetchLocationEveryTime = false
            }
        )
    }
}

@Component
class AddHighLightType12 {
    @Link
    var left: Float64
    @Link
    var top: Float64
    @Link
    var right: Float64
    @Link
    var bottom: Float64
    @Link
    var shapeType: HighLightShape
    @Link
    var isSetClickListener: Bool
    @Link
    var isSetOnHLDrewListener: Bool
    @Link
    var isFetchLocationEveryTime: Bool

    func build() {
        Column() {
            Text("RectF: Coordinates must meet the following requirements: left <= right, top <= bottom.")
            Row() {
                Text("left:")
                TextInput(placeholder: "please input left coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.left = Float64.parse(value)
                })
            }

            Row() {
                Text("top:")
                TextInput(placeholder: "please input top coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.top = Float64.parse(value)
                })
            }

            Row() {
                Text("right:")
                TextInput(placeholder: "please input right coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.right = Float64.parse(value)
                })
            }

            Row() {
                Text("bottom")
                TextInput(placeholder: "please input bottom coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.bottom = Float64.parse(value)
                })
            }

            Row() {
                Text("shape:").layoutWeight(1)
                Column() {
                    Text("矩形")
                    Radio(value: "radio1", group: "Type12").checked(true).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.RECTANGLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆")
                    Radio(value: "radio2", group: "Type12").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.CIRCLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("椭圆")
                    Radio(value: "radio3", group: "Type12").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.OVAL
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆角矩形")
                    Radio(value: "radio4", group: "Type12").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.ROUND_RECTANGLE
                        }
                    })
                }.layoutWeight(1)
            }

            Row() {
                Text("setOnClickListener:")
                Checkbox(name: "setOnClickListener", group: "Type12_setOnClickListener").select(false).onChange(
                    {
                    value: Bool => this.isSetClickListener = value
                })
            }

            Row() {
                Text("setOnHighLightDrewListener:")
                Checkbox(name: "setOnHighLightDrewListener", group: "Type12_setOnHighLightDrewListener").select(false).
                    onChange({
                    value: Bool => this.isSetOnHLDrewListener = value
                })
            }

            Row() {
                Text("isFetchLocationEveryTime:")
                Checkbox(name: "isFetchLocationEveryTime", group: "Type12_isFetchLocationEveryTime").select(false).
                    onChange({
                    value: Bool => this.isFetchLocationEveryTime = value
                })
            }
        }.alignItems(HorizontalAlign.Start).border(width: 2.px, color: Color(0x82000000)).onDisAppear(
            {
                =>
                this.left = 0.0
                this.top = 0.0
                this.right = 0.0
                this.bottom = 0.0
                this.shapeType = HighLightShape.RECTANGLE
                this.isSetClickListener = false
                this.isSetOnHLDrewListener = false
                this.isFetchLocationEveryTime = false
            }
        )
    }
}

@Component
class AddHighLightType13 {
    @Link
    var left: Float64
    @Link
    var top: Float64
    @Link
    var right: Float64
    @Link
    var bottom: Float64
    @Link
    var shapeType: HighLightShape
    @Link
    var round: Float64
    @Link
    var isSetClickListener: Bool
    @Link
    var isSetOnHLDrewListener: Bool
    @Link
    var isFetchLocationEveryTime: Bool

    func build() {
        Column() {
            Text("RectF: Coordinates must meet the following requirements: left <= right, top <= bottom.")
            Row() {
                Text("left:")
                TextInput(placeholder: "please input left coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.left = Float64.parse(value)
                })
            }

            Row() {
                Text("top:")
                TextInput(placeholder: "please input top coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.top = Float64.parse(value)
                })
            }

            Row() {
                Text("right:")
                TextInput(placeholder: "please input right coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.right = Float64.parse(value)
                })
            }

            Row() {
                Text("bottom")
                TextInput(placeholder: "please input bottom coordinates").layoutWeight(1).setType(InputType.Number).
                    onChange({
                    value: String => this.bottom = Float64.parse(value)
                })
            }

            Row() {
                Text("shape:").layoutWeight(1)
                Column() {
                    Text("矩形")
                    Radio(value: "radio1", group: "Type13").checked(true).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.RECTANGLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆")
                    Radio(value: "radio2", group: "Type13").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.CIRCLE
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("椭圆")
                    Radio(value: "radio3", group: "Type13").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.OVAL
                        }
                    })
                }.layoutWeight(1)

                Column() {
                    Text("圆角矩形")
                    Radio(value: "radio4", group: "Type13").checked(false).onChange(
                        {
                        isChecked: Bool => if (isChecked) {
                            this.shapeType = HighLightShape.ROUND_RECTANGLE
                        }
                    })
                }.layoutWeight(1)
            }

            Row() {
                Text("round:")
                TextInput(placeholder: "please input round").layoutWeight(1).setType(InputType.Number).onChange(
                    {
                    value: String => this.round = Float64.parse(value)
                })
            }

            Row() {
                Text("setOnClickListener:")
                Checkbox(name: "setOnClickListener", group: "Type13_setOnClickListener").select(false).onChange(
                    {
                    value: Bool => this.isSetClickListener = value
                })
            }

            Row() {
                Text("setOnHighLightDrewListener:")
                Checkbox(name: "setOnHighLightDrewListener", group: "Type13_setOnHighLightDrewListener").select(false).
                    onChange({
                    value: Bool => this.isSetOnHLDrewListener = value
                })
            }

            Row() {
                Text("isFetchLocationEveryTime:")
                Checkbox(name: "isFetchLocationEveryTime", group: "Type13_isFetchLocationEveryTime").select(false).
                    onChange({
                    value: Bool => this.isFetchLocationEveryTime = value
                })
            }
        }.alignItems(HorizontalAlign.Start).border(width: 2.px, color: Color(0x82000000)).onDisAppear(
            {
                =>
                this.left = 0.0
                this.top = 0.0
                this.right = 0.0
                this.bottom = 0.0
                this.shapeType = HighLightShape.RECTANGLE
                this.round = 0.0
                this.isSetClickListener = false
                this.isSetOnHLDrewListener = false
                this.isFetchLocationEveryTime = false
            }
        )
    }
}
