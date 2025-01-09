/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package highlightguide.core

public class Controller <: OnGuideLifeCycleListener {
    // 通知组件是否显示Mask蒙层
    private var observedMaskVisibleState: ObservedMaskVisibleState = ObservedMaskVisibleState(
        globalShowGuideMask: false)
    // 通知组件切换引导页
    private var observedPageIndex: ObservedPageIndex = ObservedPageIndex(globalCurrentPageIndex: -1)
    // 组件构造设置的参数
    private var builder: ?HighLightGuideBuilder = None
    // 用于指示组件Mask蒙版是否显示，结合isGuideAppear,两者皆为true时，表示组件在显示
    private var isGuideShowing: Bool = false
    // 用于指示组件是否加载完成
    private var isGuideAppear: Bool = false
    // 用于指示当前是否有动画显示
    private var animationRunning: Bool = false
    // 当前引导页页数
    private var guidePageIndex: Int64 = 0
    // 用于存储引导页显示次数
    private var preferences: ?Preferences = None

    /**
     * Controller构造类
     * @param context 用于存储显示次数的上下文
     * @param guideBuilder 组件初始化配置
     * @param observedMaskVisibleState 通知组件是否显示Mask蒙层
     * @param observedPageIndex 通知组件切换引导页
     */
    public init(context: UIAbilityContext, guideBuilder: HighLightGuideBuilder,
        observedMaskVisibleState: ObservedMaskVisibleState, observedPageIndex: ObservedPageIndex) {
        this.observedMaskVisibleState = observedMaskVisibleState
        this.observedPageIndex = observedPageIndex
        this.builder = guideBuilder
        this.createPreferences(context)
    }

    /**
     * 私有方法，不建议用户使用：用于组件通知Controller控制器当前动画状态
     * @param isAnimationRunning 动画状态：正在播放/播放完成
     */
    public func onAnimationRunning(isAnimationRunning: Bool): Unit {
        Hilog.info(0x0000, "Animation", "Animation running state: ${isAnimationRunning}")
        this.animationRunning = isAnimationRunning
    }

    /**
     * 私有方法，不建议用户使用：用于组件通知Controller控制器当前组件是否加载完成
     */
    public func onGuideAppear(): Unit {
        Hilog.info(0x0000, "Animation", "Component mask and indicator: aboutToAppear")
        this.isGuideShowing = true
        this.isGuideAppear = true
    }

    /**
     * 私有方法，不建议用户使用：用于组件通知Controller控制器当前组件是否移除
     */
    public func onGuideDisAppear(): Unit {
        this.isGuideShowing = false
        this.isGuideAppear = false
    }

    /**
     * 私有方法，不建议用户使用：用于Controller控制器通知组件是否隐藏mask蒙版
     * @returns mask蒙版状态
     */
    public func getObservedMaskVisibleState(): ObservedMaskVisibleState {
        return this.observedMaskVisibleState
    }

    /**
     * 私有方法，不建议用户使用：用于Controller控制器通知组件页面index切换
     * @returns 页面index
     */
    public func getObservedPageIndex(): ObservedPageIndex {
        return this.observedPageIndex
    }

    /**
     * 开始显示引导页
     */
    public func show(): Unit {

        // 组件名称必须设置，如果没有设置，则不显示组件引导页
        if (this.builder.isNone() || this.builder().label == "") {
            Hilog.info(0x0000, "Builder", "label is empty, please set the label for guide")
            return
        }

        // 获取组件已经显示过的次数
        var showedCount: Int32 = 0
        if (let Some(preferences) <- this.preferences) {
            let savedShowedCount: ValueType = preferences.get(this.builder().label, ValueType.NUMBER(0))
            match (savedShowedCount) {
                case ValueType.NUMBER(n) => showedCount = n
                case _ => Hilog.warn(0x0000, "ValueType", "获取到的值并不是 Int")
            }
        }

        // 显示次数控制只在不是永久显示的情况下有效
        if (!this.builder().alwaysShowGuide && showedCount >= this.builder().showCounts) {
            Hilog.info(0x0000, " HighLightGuide", "The component has been displayed ${showedCount} times.")
            return
        }

        // 如果组件已显示，不支持再次显示蒙版
        if (this.isGuideAppear) {
            Hilog.info(0x0000, "HighLightGuide", "The component is already appear, can not show again.")
            return
        }

        if (this.builder.isNone() || this.builder().guidePages.size == 0) {
            Hilog.info(0x0000, "HighLightGuide", "There is no guide to show !! Please add at least one page.")
            return
        }

        this.observedMaskVisibleState.setShowGuideMask(true)
        this.isGuideShowing = true
        this.guidePageIndex = 0
        this.showGuidePage()

        match (this.builder) {
        	case Some(builder) =>
                if(builder.visibleStateChangeListener.isSome()) {
                    builder.visibleStateChangeListener().onShowed(this)
                }
                if (!builder.alwaysShowGuide) {
                    this.savePreferencesData(builder.label, (showedCount + 1))
                }
            case _ => ()
        }
    }

    /**
     * 设置要显示的引导页页数
     * @param position 引导页的index，index 从0开始
     */
    public func showPage(position: Int64): Unit {
        if (!this.isShowing()) {
            Hilog.info(0x0000, "HighLightGuide", "The component is not showing.")
            return
        }
        if (this.animationRunning) {
            Hilog.info(0x0000, "HighLightGuide", "The component animation is running, please wait a minute.")
            return
        }
        if (position < 0) {
            Hilog.info(0x0000, "HighLightGuide",
                "The guide page position is out of range. current: ${position}, range: [ 0, ${(this.builder().guidePages.size - 1)} ]"
            )
            return
        }
        if (this.builder.isSome() && position > this.builder().guidePages.size - 1) {
            Hilog.info(0x0000, "HighLightGuide",
                "The guide page position is out of range. current: ${position} , range: [ 0, ${(this.builder().guidePages.size - 1)} ]"
            )
            this.guidePageIndex = position
            return
        }
        if (this.guidePageIndex == position) {
            Hilog.info(0x0000, "HighLightGuide",
                "The guide page position is same to current. current: ${position}")
            return
        }
        this.guidePageIndex = position
        this.showGuidePage()
    }

    /**
     * 显示上一个引导页
     */
    public func showPreviewPage(): Unit {
        if (this.animationRunning) {
            Hilog.info(0x0000, "HighLightGuide", "The component animation is running, please wait a minute.")
            return
        }
        this.showPage(this.guidePageIndex - 1)
    }

    /**
     * 移除引导页蒙版显示
     */
    public func remove(): Unit {
        if (!this.isShowing()) {
            return
        }
        Hilog.info(0x0000, "HighLightGuide", "The component should be remove.")
        this.isGuideShowing = false
        this.guidePageIndex = 0

        this.observedPageIndex.setCurrentPageIndex(-1)

        this.observedMaskVisibleState.setShowGuideMask(false)

        if (this.builder.isSome() && this.builder().visibleStateChangeListener.isSome()) {
            this.builder().visibleStateChangeListener().onRemoved(this)
        }
    }

    /**
     * 判断当前引导页是否正在显示
     * @returns 引导页蒙版层是否正在显示
     */
    public func isShowing(): Bool {
        return this.isGuideAppear && this.isGuideShowing
    }

    /**
     * 当前组件是否有动画运行，如果有，则不支持控制引导页
     * @returns 当前组件是否有动画在运行
     */
    public func isAnimationRunning(): Bool {
        return this.animationRunning
    }

    /**
     * 重置组件标签，即重置组件显示次数为0
     * @param 组件标签
     */
    public func resetLabel(label!: String = ""): Unit {
        if (let Some(builder) <- this.builder) {
            return this.savePreferencesData(builder.label, 0)
        }
        this.savePreferencesData(label, 0)
    }

    /**
     * 显示组件对应的引导页
     */
    private func showGuidePage(): Unit {
        this.observedPageIndex.setCurrentPageIndex(this.guidePageIndex)

        if (this.builder.isSome() && this.builder().pageChangedListener.isSome()) {
            this.builder().pageChangedListener().onPageChanged(this.guidePageIndex)
        }
        this.isGuideShowing = true
    }

    /**
     * 创建存储显示次数的实例
     * @param context 上下文
     */
    private func createPreferences(context: UIAbilityContext): Unit {
        try {
            getPreferences(context, "HighLightGuide", { err: ?BusinessException, val: ?Preferences =>
                if(val.isSome()) {
                    this.preferences = val
                    Hilog.info(0x0000, "HighLightGuide", 'Succeeded in getting preference')
                }
                if(err.isSome()) {
                    Hilog.error(0x0000, "HighLightGuide", 'Failed to get preferences.')
                }

            })
        } catch (err: Exception) {
            Hilog.info(0x0000, "HighLightGuide", "Failed to get preferences. message:${err.toString()}")
        }
    }

    /**
     * 更新并保存已显示的引导页次数
     * @param label 引导页组件的标签名称
     * @param count 已显示的组件次数
     */
    private func savePreferencesData(label: String, count: Int32): Unit {
        if (this.preferences.isNone()) {
            return
        }
        try {
            if (let Some(preferences) <- this.preferences) {
                preferences.put(label, ValueType.NUMBER(count))
                preferences.flush({ err: ?BusinessException, val: ?Unit =>
                    if(err.isSome()) {
                        Hilog.info(0x0000, "HighLightGuide", "Failed to flush.")
                    }
                    if(val.isSome()) {
                        Hilog.error(0x0000, "HighLightGuide", "Succeeded in flushing.")
                    }
                })
            }
        } catch (err: Exception) {
            Hilog.info(0x0000, "HighLightGuide", "Failed to flush. catch error message:${err.toString()} ")
        }
    }
}

extend<T> Option<T> {
    operator func ()(): T {
        this.getOrThrow()
    }
}
