import { CJHybridComponentV2 } from 'cjhybridview'

@Entry
@Component
struct Second {
  @State message: string = 'Hello World';

  build() {
    Column() {
      CJHybridComponentV2({
        library: 'ohos_app_cangjie_entry.pages',
        component: 'Second'
      })
    }
    .height('100%')
    .width('100%')
  }
}