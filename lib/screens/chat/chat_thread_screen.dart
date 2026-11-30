import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HardwareKeyboard, KeyDownEvent, LogicalKeyboardKey;
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/localization/app_strings.dart';
import '../../core/services/api_service.dart';
import '../../core/services/chat_service.dart';
import '../../core/services/notification_socket_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_layout.dart';
import '../../models/chat_message.dart';
import '../../providers/auth_provider.dart';
import '../../providers/chat_badge_provider.dart';
import '../../providers/notification_realtime_provider.dart';
import '../../widgets/chat_avatar.dart';
import '../../widgets/shimmer_loading.dart';

// Catatan: Composer tetap direct child Stack di dalam Chat.


class ChatThreadScreen extends ConsumerStatefulWidget {
  const ChatThreadScreen({
    super.key,
    this.bookingId,
    this.placeId,
    this.tenantId,
    required this.title,
    this.subtitle,
    this.avatarUrl,
    this.embedded = false,
    this.onCleared,
  }) : assert(
         bookingId != null || placeId != null,
         'ChatThreadScreen butuh bookingId atau placeId',
       );

  /// Percakapan lama yang terikat pada pesanan.
  final String? bookingId;

  /// Percakapan dari detail tempat, tanpa harus punya pesanan.
  final String? placeId;

  /// Diisi pemilik tempat saat membalas penyewa tertentu.
  final String? tenantId;
  final String title;

  /// Kept for compatibility; place name is intentionally not shown in chat.
  final String? subtitle;
  final String? avatarUrl;
  final bool embedded;

  /// Dipanggil setelah chat benar-benar dibersihkan di server.
  final VoidCallback? onCleared;

  @override
  ConsumerState<ChatThreadScreen> createState() => _ChatThreadScreenState();
}

class _ChatThreadScreenState extends ConsumerState<ChatThreadScreen> {
  final _controller = InMemoryChatController();

  bool _loading = true;
  bool _sending = false;
  bool _blocked = false;
  String _currentUserId = '';
  String _myName = 'Saya';
  NotificationSocketService? _socket;
  final _composerController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _tandaiDibaca());
    _load();
    _socket = ref.read(notificationSocketServiceProvider);
    _socket?.addChatMessageListener(_onChatMessage);
    _socket?.onChatMessageUpdated = _onChatMessageUpdated;
    _socket?.onChatMessageDeleted = _onChatMessageDeleted;
  }

  @override
  void dispose() {
    _socket?.removeChatMessageListener(_onChatMessage);
    _socket?.onChatMessageUpdated = null;
    _socket?.onChatMessageDeleted = null;
    _composerController.dispose();
    _controller.dispose();
    super.dispose();
  }

  Widget _composer(BuildContext context) {
    return Composer(
      textEditingController: _composerController,
      hintText: AppStrings.of(context).chatHint,
      sendOnEnter: true,
      textInputAction: TextInputAction.newline,
      keyboardType: TextInputType.multiline,
      backgroundColor: AppColors.canvas,
      inputFillColor: AppColors.surfaceMuted,
      hintColor: AppColors.secondaryText,
      textColor: AppColors.darkText,
      sendIcon: _kirimIcon(),
      sendIconColor: AppColors.white,
      emptyFieldSendIconColor: AppColors.white,
      sendButtonVisibilityMode: SendButtonVisibilityMode.disabled,
      inputBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.softBorder),
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
    );
  }

  Widget _kirimIcon() {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: _composerController,
      builder: (context, value, child) {
        final canSend = value.text.trim().isNotEmpty;

        return Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: canSend
                ? AppColors.primaryOrange
                : AppColors.primaryOrange.withValues(alpha: 0.45),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.arrow_upward,
            size: 20,
            color: AppColors.white,
          ),
        );
      },
    );
  }

  KeyEventResult _handleComposerKeyEvent(FocusNode node, KeyEvent event) {
    final enter = event.logicalKey == LogicalKeyboardKey.enter;
    final shiftPressed = HardwareKeyboard.instance.isShiftPressed;

    // Composer menangani Enter kirim; Shift + Enter ditambahkan newline.
    if (event is KeyDownEvent && enter && shiftPressed) {
      _tambahBarisBaru();
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  void _tambahBarisBaru() {
    final value = _composerController.value;
    final selection = value.selection;
    final start = selection.isValid ? selection.start : value.text.length;
    final end = selection.isValid ? selection.end : value.text.length;
    final lower = start < end ? start : end;
    final upper = start < end ? end : start;
    final newText = value.text.replaceRange(lower, upper, '\n');

    _composerController.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: lower + 1),
    );
  }

  bool get _chatTempat => (widget.placeId ?? '').isNotEmpty;

  ChatService get _service => ref.read(chatServiceProvider);

  bool _pesanMilikChat(ChatMessageModel message) {
    if (_chatTempat) {
      if (message.placeId != widget.placeId) return false;
      final tenantId = widget.tenantId;
      if (tenantId != null && tenantId.isNotEmpty && message.tenantId != tenantId) {
        return false;
      }
      return true;
    }

    return message.bookingId == widget.bookingId;
  }

  Future<List<ChatMessageModel>> _ambilPesan(String token) {
    if (_chatTempat) {
      return _service.placeMessages(
        token: token,
        placeId: widget.placeId!,
        tenantId: widget.tenantId,
      );
    }

    return _service.messages(token: token, bookingId: widget.bookingId!);
  }

  Future<int> _tandaiBacaServer(String token) {
    if (_chatTempat) {
      return _service.placeMarkRead(
        token: token,
        placeId: widget.placeId!,
        tenantId: widget.tenantId,
      );
    }

    return _service.markRead(token: token, bookingId: widget.bookingId!);
  }

  Future<ChatBlockStatus> _ambilStatusBlokir(String token) {
    if (_chatTempat) {
      return _service.placeBlockStatus(
        token: token,
        placeId: widget.placeId!,
        tenantId: widget.tenantId,
      );
    }

    return _service.blockStatus(token: token, bookingId: widget.bookingId!);
  }

  Future<void> _blokirKontak(String token) {
    if (_chatTempat) {
      return _service.placeBlockContact(
        token: token,
        placeId: widget.placeId!,
        tenantId: widget.tenantId,
      );
    }

    return _service.blockContact(token: token, bookingId: widget.bookingId!);
  }

  Future<void> _bukaBlokirKontak(String token) {
    if (_chatTempat) {
      return _service.placeUnblockContact(
        token: token,
        placeId: widget.placeId!,
        tenantId: widget.tenantId,
      );
    }

    return _service.unblockContact(token: token, bookingId: widget.bookingId!);
  }

  Future<void> _bersihkanPesan(String token) {
    if (_chatTempat) {
      return _service.placeClearMessages(
        token: token,
        placeId: widget.placeId!,
        tenantId: widget.tenantId,
      );
    }

    return _service.clearMessages(token: token, bookingId: widget.bookingId!);
  }

  Future<ChatMessageModel> _kirimPesan(String token, String body) {
    if (_chatTempat) {
      return _service.placeSend(
        token: token,
        placeId: widget.placeId!,
        tenantId: widget.tenantId,
        body: body,
      );
    }

    return _service.send(token: token, bookingId: widget.bookingId!, body: body);
  }

  Future<ChatMessageModel> _ubahPesan(
    String token,
    String messageId,
    String body,
  ) {
    if (_chatTempat) {
      return _service.placeEditMessage(
        token: token,
        placeId: widget.placeId!,
        tenantId: widget.tenantId,
        messageId: messageId,
        body: body,
      );
    }

    return _service.editMessage(
      token: token,
      bookingId: widget.bookingId!,
      messageId: messageId,
      body: body,
    );
  }

  Future<void> _hapusPesan(String token, String messageId) {
    if (_chatTempat) {
      return _service.placeDeleteMessage(
        token: token,
        placeId: widget.placeId!,
        tenantId: widget.tenantId,
        messageId: messageId,
      );
    }

    return _service.deleteMessage(
      token: token,
      bookingId: widget.bookingId!,
      messageId: messageId,
    );
  }

  Future<void> _tandaiDibaca() async {
    final token = ref.read(authNotifierProvider.select((s) => s.token));
    if (token == null) return;

    try {
      final total = await _tandaiBacaServer(token);
      if (!mounted) return;
      ref.read(chatBadgeProvider.notifier).setTotal(total);
    } catch (_) {
    }
  }

  Future<void> _load() async {
    await Future<void>.value();

    final user = ref.read(authNotifierProvider).user;
    _currentUserId = user?.id ?? '';
    _myName = user?.nama ?? 'Saya';

    final token = ref.read(authNotifierProvider.select((s) => s.token));
    if (token == null) {
      if (mounted) setState(() => _loading = false);
      return;
    }

    try {
      final messages = await _ambilPesan(token);

      if (!mounted) return;
      await _controller.setMessages(messages.map(_toTextMessage).toList());

      final blockStatus = await _ambilStatusBlokir(token);
      if (mounted) setState(() => _blocked = blockStatus.blocked);
    } catch (_) {
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _onChatMessage(Map<String, dynamic> data) async {
    if (!mounted || _loading) return;

    try {
      final message = ChatMessageModel.fromJson(data);
      if (!_pesanMilikChat(message)) return;
      if (message.senderId == _currentUserId) return;
      await _addMessage(message);
      unawaited(_tandaiDibaca());
    } catch (_) {
    }
  }

  Future<void> _onChatMessageUpdated(Map<String, dynamic> data) async {
    if (!mounted) return;
    try {
      final message = ChatMessageModel.fromJson(data);
      if (!_pesanMilikChat(message)) return;
      final oldMessage = _findMessage(message.id);
      if (oldMessage != null) {
        await _controller.updateMessage(oldMessage, _toTextMessage(message));
      }
    } catch (_) {}
  }

  Future<void> _onChatMessageDeleted(Map<String, dynamic> data) async {
    if (!mounted) return;
    final messageId = data['id']?.toString();
    if (messageId == null) return;

    if (_chatTempat) {
      if (data['place_id']?.toString() != widget.placeId) return;
      final tenantId = widget.tenantId;
      if (tenantId != null &&
          tenantId.isNotEmpty &&
          data['tenant_id']?.toString() != tenantId) {
        return;
      }
    } else if (data['booking_id']?.toString() != widget.bookingId) {
      return;
    }

    final oldMessage = _findMessage(messageId);
    if (oldMessage != null) {
      await _controller.removeMessage(oldMessage);
    }
  }

  Message? _findMessage(String id) {
    for (final message in _controller.messages) {
      if (message.id == id) return message;
    }
    return null;
  }

  Future<void> _addMessage(ChatMessageModel message) async {
    if (!mounted) return;
    if (_controller.messages.any((m) => m.id == message.id)) return;
    await _controller.insertMessage(_toTextMessage(message));
  }

  TextMessage _toTextMessage(ChatMessageModel message) {
    return TextMessage(
      id: message.id,
      authorId: message.senderId,
      text: message.body,
      createdAt: message.createdAt,
      sentAt: message.createdAt,
      status: MessageStatus.seen,
    );
  }

  Future<void> _onMessageSend(String text) async {
    final body = text.trim();
    if (body.isEmpty || _sending) return;

    final token = ref.read(authNotifierProvider.select((s) => s.token));
    if (token == null) return;

    _sending = true;
    try {
      final message = await _kirimPesan(token, body);

      if (!mounted) return;
      await _addMessage(message);
    } catch (error) {
      if (!mounted) return;
      final message = error is ApiException && error.message == 'anda di blokir'
          ? 'anda di blokir'
           : AppStrings.of(context).chatSendFailed;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    } finally {
      _sending = false;
    }
  }

  Future<void> _clearChat() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(AppStrings.of(context).chatClearTitle),
        content: Text(AppStrings.of(context).chatClearContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(AppStrings.of(context).commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(AppStrings.of(context).chatClearConfirm),
          ),
        ],
      ),
    );

    if (!mounted || confirmed != true) return;

    // Bersihkan layar langsung, jangan tunggu server menjawab.
    await _controller.setMessages(const []);

    final token = ref.read(authNotifierProvider.select((s) => s.token));
    if (token == null) return;

    try {
      await _bersihkanPesan(token);
      await _tandaiDibaca();

      if (!mounted) return;
      widget.onCleared?.call();

      if (!widget.embedded && mounted) {
        Navigator.of(context).pop();
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.of(context).chatClearFailed)),
      );
    }
  }

  Future<void> _toggleBlocked() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_blocked ? AppStrings.of(context).chatUnblockTitle : AppStrings.of(context).chatBlockTitle),
        content: Text(
          _blocked
              ? AppStrings.of(context).chatUnblockContent
              : AppStrings.of(context).chatBlockContent,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(AppStrings.of(context).commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(AppStrings.of(context).commonYes),
          ),
        ],
      ),
    );

    if (!mounted || confirmed != true) return;

    final token = ref.read(authNotifierProvider.select((s) => s.token));
    if (token == null) return;

    try {
      if (_blocked) {
        await _bukaBlokirKontak(token);
      } else {
        await _blokirKontak(token);
      }

      if (!mounted) return;
      setState(() => _blocked = !_blocked);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.of(context).chatBlockToggleFailed)),
      );
    }
  }

  Future<void> _showMessageActions(Message message) async {
    if (!mounted || message.authorId != _currentUserId || message is! TextMessage) {
      return;
    }

    final action = await showDialog<_ChatMessageAction>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: Text(AppStrings.of(context).chatPickAction),
        children: [
          SimpleDialogOption(
            onPressed: () =>
                Navigator.of(dialogContext).pop(_ChatMessageAction.edit),
            child: Text(AppStrings.of(context).chatEditMessage),
          ),
          SimpleDialogOption(
            onPressed: () =>
                Navigator.of(dialogContext).pop(_ChatMessageAction.delete),
            child: Text(
              AppStrings.of(context).chatDeleteMessage,
              style: const TextStyle(color: AppColors.danger),
            ),
          ),
        ],
      ),
    );

    if (!mounted || action == null) return;
    if (action == _ChatMessageAction.edit) {
      await _editMessage(message);
    } else {
      await _deleteMessage(message);
    }
  }

  Future<void> _editMessage(TextMessage message) async {
    final textController = TextEditingController(text: message.text);

    final newText = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(AppStrings.of(context).chatEditMessage),
        content: TextField(
          controller: textController,
          autofocus: true,
          maxLines: null,
          keyboardType: TextInputType.multiline,
          textInputAction: TextInputAction.newline,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(AppStrings.of(context).commonCancel),
          ),
          FilledButton(
            onPressed: () {
              final text = textController.text.trim();
              if (text.isNotEmpty) Navigator.of(dialogContext).pop(text);
            },
            child: Text(AppStrings.of(context).chatSave),
          ),
        ],
      ),
    );

    textController.dispose();

    if (!mounted || newText == null || newText == message.text) return;
    final token = ref.read(authNotifierProvider.select((s) => s.token));
    if (token == null) return;

    try {
      final updated = await _ubahPesan(token, message.id, newText);

      if (!mounted) return;
      final oldMessage = _findMessage(message.id);
      if (oldMessage != null) {
        await _controller.updateMessage(oldMessage, _toTextMessage(updated));
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.of(context).chatEditFailed)),
      );
    }
  }

  Future<void> _deleteMessage(TextMessage message) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(AppStrings.of(context).chatDeleteTitle),
        content: Text(
          AppStrings.of(context).chatDeleteContent,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(AppStrings.of(context).commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(AppStrings.of(context).chatDelete),
          ),
        ],
      ),
    );

    if (!mounted || confirmed != true) return;
    final token = ref.read(authNotifierProvider.select((s) => s.token));
    if (token == null) return;

    try {
      await _hapusPesan(token, message.id);

      if (!mounted) return;
      final oldMessage = _findMessage(message.id);
      if (oldMessage != null) await _controller.removeMessage(oldMessage);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.of(context).chatDeleteFailed)),
      );
    }
  }

  Future<User> _resolveUser(UserID id) async {
    final name = id == _currentUserId ? _myName : widget.title;
    return User(id: id, name: name);
  }

  Widget _header() {
    return Row(
      children: [
        ChatAvatar(name: widget.title, imageUrl: widget.avatarUrl, size: 36),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Text(
            widget.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.charcoal,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        PopupMenuButton<_ChatMenuAction>(
          tooltip: AppStrings.of(context).chatMenu,
          padding: EdgeInsets.zero,
          onSelected: (action) {
            if (action == _ChatMenuAction.clear) {
              _clearChat();
            } else {
              _toggleBlocked();
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: _ChatMenuAction.clear,
              child: Text(AppStrings.of(context).chatClear),
            ),
            PopupMenuItem(
              value: _ChatMenuAction.block,
              child: Text(_blocked ? AppStrings.of(context).chatUnblock : AppStrings.of(context).chatBlock),
            ),
          ],
          child: const SizedBox(
            width: 48,
            height: 48,
            child: Center(
              child: Text(
                ':',
                style: TextStyle(
                  color: AppColors.charcoal,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.xxxl),
      ],
    );
  }

  Widget _percakapan() {
    final chat = Focus(
      onKeyEvent: _handleComposerKeyEvent,
      child: Chat(
        currentUserId: _currentUserId,
        resolveUser: _resolveUser,
        chatController: _controller,
        onMessageSend: _onMessageSend,
        onMessageLongPress:
            (context, message, {required index, required details}) =>
                _showMessageActions(message),
        onMessageSecondaryTap:
            (context, message, {required index, details}) =>
                _showMessageActions(message),
        backgroundColor: AppColors.surfaceMuted,
        builders: Builders(composerBuilder: _composer),
        theme: ChatTheme.light().copyWith(
          colors: ChatTheme.light().colors.copyWith(
            primary: AppColors.primaryDeep,
            onPrimary: AppColors.white,
            surface: AppColors.surfaceMuted,
            surfaceContainer: AppColors.white,
            surfaceContainerLow: AppColors.white,
            surfaceContainerHigh: AppColors.lightOrange,
          ),
          shape: BorderRadius.circular(18),
        ),
      ),
    );

    return _loading ? const _ChatThreadSkeleton() : chat;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.embedded) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: AppColors.canvas,
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.md,
              AppSpacing.xl,
              AppSpacing.md,
            ),
            child: Column(
              children: [
                _header(),
                const SizedBox(height: AppSpacing.md),
                const Divider(height: 1, color: AppColors.softBorder),
              ],
            ),
          ),
          Expanded(child: _percakapan()),
        ],
      );
    }

    return Scaffold(
      backgroundColor: AppColors.surfaceMuted,
      appBar: AppBar(
        backgroundColor: AppColors.canvas,
        foregroundColor: AppColors.charcoal,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: const BackButton(color: AppColors.charcoal),
        titleSpacing: 0,
        title: _header(),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: AppColors.softBorder),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.only(top: AppSpacing.md),
          child: _percakapan(),
        ),
      ),
    );
  }
}

class _ChatThreadSkeleton extends StatelessWidget {
  const _ChatThreadSkeleton();

  @override
  Widget build(BuildContext context) {
    return ShimmerLoading(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Align(
            alignment: Alignment.centerLeft,
            child: ShimmerBox(width: 220, height: 54, radius: 18),
          ),
          SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: ShimmerBox(width: 180, height: 46, radius: 18),
          ),
          SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: ShimmerBox(width: 260, height: 62, radius: 18),
          ),
          SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: ShimmerBox(width: 160, height: 46, radius: 18),
          ),
        ],
      ),
    );
  }
}
enum _ChatMessageAction { edit, delete }
enum _ChatMenuAction { clear, block }
