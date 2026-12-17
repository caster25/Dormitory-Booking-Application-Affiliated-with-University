import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/features/chat/data/datasources/chat_encryption_session.dart';
import 'package:dorm_app/features/chat/data/datasources/chat_remote_datasource.dart';
import 'package:dorm_app/features/chat/presentation/viewmodels/chat_vm.dart';

extension ChatL10n on AppLocalizations {
  String chatLookupMessage(ChatLookupException e) => switch (e.reason) {
        ChatLookupError.noConversation => chatNoConversation,
        ChatLookupError.userNotFound => userNotFound,
        ChatLookupError.dormitoryNotFound => dormNotFound,
      };

  String chatActionMessage(ChatActionException e) => switch (e.reason) {
        ChatActionError.messageMissing => chatMessageMissing,
        ChatActionError.notOwnMessage => chatNotOwnMessage,
      };

  LockedMessageLabels get lockedMessageLabels => LockedMessageLabels(
        otherDevice: chatLockedOtherDevice,
        decrypting: chatLockedDecrypting,
        failed: chatLockedFailed,
        encrypted: chatLockedEncrypted,
      );
}
