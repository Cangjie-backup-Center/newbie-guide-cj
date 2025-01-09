import { CJHybridComponentV2 } from 'cjhybridview'

@Entry
@Component
struct Page {
  @State message: string = 'Hello World';

  build() {
    Column() {
      CJHybridComponentV2({
        library: 'ohos_app_cangjie_entry',
        component: 'Page'
      })
    }
    .height('100%')
    .width('100%')
  }
}