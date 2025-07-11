package ohos_app_cangjie_entry_test.LLT

import std.unittest.*
import std.unittest.common.*
import std.unittest.testmacro.*
import ohos.ui_test.*
internal import highlightguide.*
internal import highlightguide.model.*
internal import highlightguide.core.*

@Test
class TestExample {
    @TestCase
    func testSimple(): Unit {
        let driver = Driver.create()
        let componentButton1 = driver.findComponent(On().id("Simple"))
        componentButton1.click()
        driver.delayMs(2000)
        let componentButton2 = driver.findComponent(On().id("simple_back"))
        componentButton2.click()
        driver.delayMs(2000)
    }

    @TestCase
    func testDuihuakuang(): Unit {
        let driver = Driver.create()
        let componentButton1 = driver.findComponent(On().id("duihuakuang"))
        componentButton1.click()
        driver.delayMs(2000)
        let componentButton2 = driver.findComponent(On().id("Dialog"))
        componentButton2.click()
        driver.delayMs(2000)

        let componentButton3 = driver.findComponent(On().id("duihuakuangok"))
        componentButton3.click()
        driver.delayMs(2000)

        let componentButton4 = driver.findComponent(On().id("shouye"))
        componentButton4.click()
        driver.delayMs(2000)
    }

    @TestCase
    func testAnchor(): Unit {
        let driver = Driver.create()
        let componentButton1 = driver.findComponent(On().id("anchorindex"))
        componentButton1.click()
        driver.delayMs(2000)
        let componentButton2 = driver.findComponent(On().id("anchor"))
        componentButton2.click()
        driver.delayMs(2000)

        let componentButton3 = driver.findComponent(On().id("anchorback"))
        componentButton3.click()
        driver.delayMs(2000)

        let componentButton4 = driver.findComponent(On().id("anchorshouye"))
        componentButton4.click()
        driver.delayMs(2000)
    }

    @TestCase
    func testListener(): Unit {
        let driver = Driver.create()
        let componentButton1 = driver.findComponent(On().id("listenerindex"))
        componentButton1.click()
        driver.delayMs(2000)
        let componentButton2 = driver.findComponent(On().id("Listener"))
        componentButton2.click()
        driver.delayMs(2000)

        let componentButton3 = driver.findComponent(On().id("listenerback"))
        componentButton3.click()
        driver.delayMs(2000)

        let componentButton4 = driver.findComponent(On().id("listenershouye"))
        componentButton4.click()
        driver.delayMs(2000)
    }

    @TestCase
    func testRectf(): Unit {
        let driver = Driver.create()
        let componentButton1 = driver.findComponent(On().id("rectfindex"))
        componentButton1.click()
        driver.delayMs(2000)
        let componentButton2 = driver.findComponent(On().id("rectf"))
        componentButton2.click()
        driver.delayMs(2000)

        let componentButton3 = driver.findComponent(On().id("rectfback"))
        componentButton3.click()
        driver.delayMs(2000)

        let componentButton4 = driver.findComponent(On().id("rectfshouye"))
        componentButton4.click()
        driver.delayMs(2000)
    }

    @TestCase
    func testMore(): Unit {
        let driver = Driver.create()
        let componentButton1 = driver.findComponent(On().id("moreindex"))
        componentButton1.click()
        driver.delayMs(2000)

        let componentButton2 = driver.findComponent(On().id("more2"))
        componentButton2.click()
        driver.delayMs(2000)

        let componentButton21 = driver.findComponent(On().id("showPreviewPage"))
        componentButton21.click()
        driver.delayMs(2000)

        let componentButton22 = driver.findComponent(On().id("more2"))
        componentButton22.click()
        driver.delayMs(2000)

        let componentButton3 = driver.findComponent(On().id("more3"))
        componentButton3.click()
        driver.delayMs(2000)

        let componentButton4 = driver.findComponent(On().id("more4"))
        componentButton4.click()
        driver.delayMs(2000)

        let componentButton5 = driver.findComponent(On().id("moreshouye"))
        componentButton5.click()
        driver.delayMs(2000)
    }

    @TestCase
    func testGuidePag1(): Unit {
        let driver = Driver.create()
        let componentButton1 = driver.findComponent(On().id("guidePageindex"))
        componentButton1.click()
        driver.delayMs(2000)

        let componentButton21 = driver.findComponent(On().id("setbuilder"))
        componentButton21.click()
        driver.delayMs(2000)

        let componentButton2 = driver.findComponent(On().id("componentId_circle"))
        componentButton2.click()
        driver.delayMs(2000)

        let componentButton3 = driver.findComponent(On().id("indicator1_back"))
        componentButton3.click()
        driver.delayMs(2000)

        let componentButton4 = driver.findComponent(On().id("componentId_round"))
        componentButton4.click()
        driver.delayMs(2000)

        let componentButton5 = driver.findComponent(On().id("indicator1_back"))
        componentButton5.click()
        driver.delayMs(2000)

        let componentButton6 = driver.findComponent(On().id("componentId_rect"))
        componentButton6.click()
        driver.delayMs(2000)

        let componentButton7 = driver.findComponent(On().id("indicator1_back"))
        componentButton7.click()
        driver.delayMs(2000)

        let componentButton8 = driver.findComponent(On().id("componentId_oval"))
        componentButton8.click()
        driver.delayMs(2000)

        let componentButton9 = driver.findComponent(On().id("indicator1_back"))
        componentButton9.click()
        driver.delayMs(2000)

        let componentButton10 = driver.findComponent(On().id("RectF_circle"))
        componentButton10.click()
        driver.delayMs(2000)

        let componentButton11 = driver.findComponent(On().id("indicator1_back"))
        componentButton11.click()
        driver.delayMs(2000)

        let componentButton12 = driver.findComponent(On().id("RectF_round"))
        componentButton12.click()
        driver.delayMs(2000)

        let componentButton13 = driver.findComponent(On().id("indicator1_back"))
        componentButton13.click()
        driver.delayMs(2000)

        let componentButton14 = driver.findComponent(On().id("RectF_rect"))
        componentButton14.click()
        driver.delayMs(2000)

        let componentButton15 = driver.findComponent(On().id("indicator1_back"))
        componentButton15.click()
        driver.delayMs(2000)

        let componentButton16 = driver.findComponent(On().id("RectF_oval"))
        componentButton16.click()
        driver.delayMs(2000)

        let componentButton17 = driver.findComponent(On().id("indicator1_back"))
        componentButton17.click()
        driver.delayMs(2000)
    }

    @TestCase
    func testGuidePag2(): Unit {
        let driver = Driver.create()

        let componentButton2 = driver.findComponent(On().id("RectF_circle_options"))
        componentButton2.click()
        driver.delayMs(2000)

        let componentButton3 = driver.findComponent(On().id("indicator1_back"))
        componentButton3.click()
        driver.delayMs(2000)

        let componentButton4 = driver.findComponent(On().id("RectF_round_options"))
        componentButton4.click()
        driver.delayMs(2000)

        let componentButton5 = driver.findComponent(On().id("indicator1_back"))
        componentButton5.click()
        driver.delayMs(2000)

        let componentButton6 = driver.findComponent(On().id("RectF_rect_options"))
        componentButton6.click()
        driver.delayMs(2000)

        let componentButton7 = driver.findComponent(On().id("indicator1_back"))
        componentButton7.click()
        driver.delayMs(2000)

        let componentButton8 = driver.findComponent(On().id("RectF_oval_options"))
        componentButton8.click()
        driver.delayMs(2000)

        let componentButton9 = driver.findComponent(On().id("indicator1_back"))
        componentButton9.click()
        driver.delayMs(2000)

        let componentButton10 = driver.findComponent(On().id("componentId_circle_options"))
        componentButton10.click()
        driver.delayMs(2000)

        let componentButton11 = driver.findComponent(On().id("indicator1_back"))
        componentButton11.click()
        driver.delayMs(2000)

        let componentButton12 = driver.findComponent(On().id("componentId_round_options"))
        componentButton12.click()
        driver.delayMs(2000)

        let componentButton13 = driver.findComponent(On().id("indicator1_back"))
        componentButton13.click()
        driver.delayMs(2000)

        let componentButton14 = driver.findComponent(On().id("componentId_rect_options"))
        componentButton14.click()
        driver.delayMs(2000)

        let componentButton15 = driver.findComponent(On().id("indicator1_back"))
        componentButton15.click()
        driver.delayMs(2000)

        let componentButton16 = driver.findComponent(On().id("componentId_oval_options"))
        componentButton16.click()
        driver.delayMs(2000)

        let componentButton19 = driver.findComponent(On().id("RectF_circle_options"))
        componentButton19.click()
        driver.delayMs(2000)

        let componentButton17 = driver.findComponent(On().id("indicator1_back"))
        componentButton17.click()
        driver.delayMs(2000)

        let componentButton18 = driver.findComponent(On().id("params_shouye"))
        componentButton18.click()
        driver.delayMs(2000)
    }

    @TestCase
    func testRectF(): Unit {
        let driver = Driver.create()
        let componentButton1 = driver.findComponent(On().id("RectFindex"))
        componentButton1.click()
        driver.delayMs(2000)

        let componentButton2 = driver.findComponent(On().id("rectFInit"))
        componentButton2.click()
        driver.delayMs(2000)

        let componentButton3 = driver.findComponent(On().id("rectFcheck"))
        componentButton3.click()
        driver.delayMs(2000)

        let componentButton4 = driver.findComponent(On().id("rectf_shouye"))
        componentButton4.click()
        driver.delayMs(2000)
    }

    @TestCase
    func testHighlight(): Unit {
        let driver = Driver.create()
        let componentButton1 = driver.findComponent(On().id("HighlightFindex"))
        componentButton1.click()
        driver.delayMs(2000)

        let componentButton2 = driver.findComponent(On().id("highlight_rectf_isComponentHighLight"))
        componentButton2.click()
        driver.delayMs(2000)

        let componentButton3 = driver.findComponent(On().id("highlight_Component_isComponentHighLight"))
        componentButton3.click()
        driver.delayMs(2000)

        let componentButton4 = driver.findComponent(On().id("highlight_shouye"))
        componentButton4.click()
        driver.delayMs(2000)
    }

    @TestCase
    func testControl(): Unit {
        let driver = Driver.create()
        let componentButton1 = driver.findComponent(On().id("ControlTestindex"))
        componentButton1.click()
        driver.delayMs(2000)

        let componentButton2 = driver.findComponent(On().id("setLabel1"))
        componentButton2.click()
        driver.delayMs(2000)

        let componentButton3 = driver.findComponent(On().id("control_show"))
        componentButton3.click()
        driver.delayMs(2000)

        let componentButton4 = driver.findComponent(On().id("setLabel2"))
        componentButton4.click()
        driver.delayMs(2000)

         let componentButton5 = driver.findComponent(On().id("control_show"))
        componentButton5.click()
        driver.delayMs(2000)

        let componentButton6 = driver.findComponent(On().id("setLabel3"))
        componentButton6.click()
        driver.delayMs(2000)

        let componentButton7 = driver.findComponent(On().id("control_show"))
        componentButton7.click()
        driver.delayMs(2000)

        let componentButton8 = driver.findComponent(On().id("controlshouye"))
        componentButton8.click()
        driver.delayMs(2000)
    }

    @TestCase
    func testComponentRectFUtil(): Unit {
        let driver = Driver.create()

        let componentButton11 = driver.findComponent(On().id("ComponentRectFUtilTest"))
        componentButton11.click()
        driver.delayMs(2000)

        let componentButton1 = driver.findComponent(On().id("parentId"))
        componentButton1.click()
        driver.delayMs(2000)

        let componentButton2 = driver.findComponent(On().id("componentGlobalRect1"))
        componentButton2.click()
        driver.delayMs(2000)

        let componentButton3 = driver.findComponent(On().id("parentId1"))
        componentButton3.click()
        driver.delayMs(2000)

        let componentButton4 = driver.findComponent(On().id("componentGlobalRect2"))
        componentButton4.click()
        driver.delayMs(2000)

         let componentButton5 = driver.findComponent(On().id("getComponentRectF2"))
        componentButton5.click()
        driver.delayMs(2000)

        let componentButton8 = driver.findComponent(On().id("ComponentRectFUtilshouye"))
        componentButton8.click()
        driver.delayMs(2000)

    }


}