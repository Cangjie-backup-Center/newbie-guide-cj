import { CJHybridComponentV2 } from 'cjhybridview'

@Entry
@Component
struct Fifth_listener {
  @State message: string = 'Hello World';

  build() {
    Column() {
      CJHybridComponentV2({
        library: 'ohos_app_cangjie_entry.pages',
        component: 'Fifth_listener'
      })
    }
    .height('100%')
    .width('100%')
  }
}