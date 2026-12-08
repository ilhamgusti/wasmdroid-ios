import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {
    let url: URL

    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        config.websiteDataStore = .default()   // simpan cache image di disk antar sesi

        // Laporkan ke log Xcode apakah halaman cross-origin isolated
        // (syarat SharedArrayBuffer / wasm threads).
        let probe = WKUserScript(source: """
            window.webkit.messageHandlers.probe.postMessage({
              crossOriginIsolated: self.crossOriginIsolated,
              sharedArrayBuffer: typeof SharedArrayBuffer !== 'undefined',
              webgl2: !!document.createElement('canvas').getContext('webgl2'),
              ua: navigator.userAgent
            });
            """, injectionTime: .atDocumentEnd, forMainFrameOnly: true)
        config.userContentController.addUserScript(probe)
        config.userContentController.add(context.coordinator, name: "probe")

        let web = WKWebView(frame: .zero, configuration: config)
        web.navigationDelegate = context.coordinator
        web.scrollView.isScrollEnabled = false
        web.scrollView.bounces = false
        web.scrollView.contentInsetAdjustmentBehavior = .never
        web.isOpaque = false
        web.backgroundColor = .black
        #if DEBUG
        web.isInspectable = true   // debug lewat Safari > Develop di Mac
        #endif
        web.load(URLRequest(url: url))
        return web
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKNavigationDelegate, WKScriptMessageHandler {
        func userContentController(_ c: WKUserContentController, didReceive m: WKScriptMessage) {
            print("[probe]", m.body)
        }

        // iOS membunuh proses WebContent kalau memori kebanyakan: muat ulang.
        func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
            print("[webview] WebContent process terminated (kemungkinan kehabisan memori), reload")
            webView.reload()
        }

        func webView(_ webView: WKWebView, didFail nav: WKNavigation!, withError error: Error) {
            print("[webview] fail:", error)
        }

        func webView(_ webView: WKWebView, didFailProvisionalNavigation nav: WKNavigation!, withError error: Error) {
            print("[webview] provisional fail:", error)
        }
    }
}
