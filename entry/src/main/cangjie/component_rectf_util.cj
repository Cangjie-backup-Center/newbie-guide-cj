/**
 * Created on 2025/8/22
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

@Entry
@Component
class ComponentRectFUtilTest {

    func build() {
        Column() {
            Row() {
                Button("首页").id("ComponentRectFUtilshouye").onClick({
                    evt => Router.back()
                })
             }.margin(top: 10)
            Row() {
                Button("parentId=空").id("parentId").onClick({
                    evt => ComponentRectFUtil.getComponentRectF("", "")
                })
            }.margin(top: 10)

             Divider().strokeWidth(2).color(0x007DFF)

            Row() {
                Button("componentGlobalRect id =空").id("componentGlobalRect1").onClick({
                    evt => ComponentRectFUtil.componentGlobalRect("")
                })
                Button("parentId id!= 空").id("parentId1").onClick({
                    evt => ComponentRectFUtil.getComponentRectF("q", "e")
                })
            }.margin(top: 10,bottom: 10)

            Divider().strokeWidth(2).color(0x007DFF)

            Row() {
                Button("componentGlobalRect id ！=空").id("componentGlobalRect2").onClick({
                    evt => ComponentRectFUtil.componentGlobalRect("q")
                })
                Button("getComponentRectF id =空").id("getComponentRectF2").onClick({
                    evt => ComponentRectFUtil.getComponentRectF("q", "e")
                })
            }.margin(top: 10)

            Divider().strokeWidth(2).color(0x007DFF)

        }.alignItems(HorizontalAlign.Start).width(100.percent).height(40.percent)
    }

}