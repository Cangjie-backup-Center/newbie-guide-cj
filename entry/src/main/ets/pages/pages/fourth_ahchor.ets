import { CJHybridComponentV2 } from 'cjhybridview'

@Entry
@Component
struct Fourth_ahchor {
  @State message: string = 'Hello World';

  build() {
    Column() {
      CJHybridComponentV2({
        library: 'ohos_app_cangjie_entry.pages',
        component: 'Fourth_ahchor'
      })
    }
    .height('100%')
    .width('100%')
  }
}