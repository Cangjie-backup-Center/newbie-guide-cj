import { CJHybridComponentV2 } from 'cjhybridview'

@Entry
@Component
struct Input_guide_params {
  @State message: string = 'Hello World';

  build() {
    Column() {
      CJHybridComponentV2({
        library: 'ohos_app_cangjie_entry.pages',
        component: 'Input_guide_params'
      })
    }
    .height('100%')
    .width('100%')
  }
}