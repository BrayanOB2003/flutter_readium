# Book-mode page turns call these by name. R2WebView is final, so the
# reader's root view reaches them after the WebView has handled the touch.
-keepclassmembers class org.readium.r2.navigator.R2WebView {
    void setCurrentItem(int, boolean);
}
-keepclassmembers class org.readium.r2.navigator.R2BasicWebView {
    void scrollLeft(boolean);
    void scrollRight(boolean);
    boolean getScrollMode();
    boolean isSelecting;
}

# PdfReaderFragment reaches into PdfView by name: it swaps the render scope to add an
# exception handler (androidx.pdf 1.0.0-beta01 has none) and turns off the scroll counter.
-keepclassmembers class androidx.pdf.view.PdfView {
    kotlinx.coroutines.CoroutineScope getBackgroundScope$pdf_viewer();
    void setBackgroundScope$pdf_viewer(kotlinx.coroutines.CoroutineScope);
    void setEnableDefaultFastScrollerRendering$pdf_viewer(boolean);
}
