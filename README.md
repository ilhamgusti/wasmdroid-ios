# WasmdroidApp

App iOS minimal: WKWebView layar penuh yang membuka https://wasmdroid.dev/.

## Build (di Mac)

    brew install xcodegen
    xcodegen generate
    open WasmdroidApp.xcodeproj

Pilih Team di Signing & Capabilities, lalu Run ke iPhone (iOS 16.4+).

## Cek

Di console Xcode ada baris `[probe]`: `crossOriginIsolated` dan
`sharedArrayBuffer` harus `true`, dan `webgl2` juga `true`.
Debug halaman: Safari di Mac > Develop > [iPhone] > wasmdroid.

## Catatan

Ini hanya pembungkus WKWebView. wasmdroid (Android di kernel Linux yang
dikompilasi ke WebAssembly) adalah proyek terpisah dan bukan milik repo ini;
semua kode Android/kernel dimuat langsung dari https://wasmdroid.dev/.
