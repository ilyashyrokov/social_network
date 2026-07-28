import 'package:share_plus/share_plus.dart';

void sharePost(String text) {
  SharePlus.instance.share(ShareParams(text: text));
}
