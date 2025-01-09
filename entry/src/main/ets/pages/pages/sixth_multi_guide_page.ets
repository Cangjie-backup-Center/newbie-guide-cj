import { CJHybridComponentV2 } from 'cjhybridview'

@Entry
@Component
struct Sixth_multi_guide_page {
  @State message: string = 'Hello World';

  build() {
    Column() {
      CJHybridComponentV2({
        library: 'ohos_app_cangjie_entry.pages',
        component: 'Sixth_multi_guide_page'
      })
    }
    .height('100%')
    .width('100%')
  }
}