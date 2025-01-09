import { CJHybridComponentV2 } from 'cjhybridview'

@Entry
@Component
struct Third_dialog {
  @State message: string = 'Hello World';

  build() {
    Column() {
      CJHybridComponentV2({
        library: 'ohos_app_cangjie_entry.pages',
        component: 'Third_dialog'
      })
    }
    .height('100%')
    .width('100%')
  }
}