// ignore_for_file: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:js_util' as js_util;
import 'dart:typed_data';

Future<bool> copyPngBytesToClipboard(Uint8List pngBytes) async {
  try {
    final clipboard = html.window.navigator.clipboard;
    if (clipboard == null) return false;
    final blob = html.Blob([pngBytes], 'image/png');
    final clipboardItemCtor = js_util.getProperty(html.window, 'ClipboardItem');
    if (clipboardItemCtor == null) return false;
    final itemData = js_util.jsify({'image/png': blob});
    final item = js_util.callConstructor(clipboardItemCtor, [itemData]);
    await js_util.promiseToFuture(
      js_util.callMethod(clipboard, 'write', [
        [item]
      ]),
    );
    return true;
  } catch (_) {
    return false;
  }
}
