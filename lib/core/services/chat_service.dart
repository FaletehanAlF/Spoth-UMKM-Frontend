import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/services/api_service.dart';
import '../../models/chat_message.dart';

final chatServiceProvider = Provider<ChatService>((ref) {
  return ChatService(ref.watch(apiServiceProvider));
});

/// REST chat sederhana. Realtime ditangani socket, REST tetap sumber data.
///
/// Ada dua jenis percakapan:
/// - `booking`: chat lama yang terikat pada pesanan.
/// - `place`: chat baru dari detail tempat, tanpa harus membuat pesanan.
class ChatService {
  ChatService(this._apiService);

  final ApiService _apiService;

  Future<List<ChatConversation>> conversations({required String token}) async {
    final body = await _apiService.get('/chat/conversations', token: token);
    final data = body['data'] as Map<String, dynamic>?;
    final items = data?['conversations'] as List<dynamic>? ?? const [];
    return items.whereType<Map<String, dynamic>>().map(ChatConversation.fromJson).toList();
  }

  Future<List<ChatMessageModel>> messages({
    required String token,
    required String bookingId,
  }) {
    return _messages(token, _ChatTarget.booking(bookingId));
  }

  Future<List<ChatMessageModel>> placeMessages({
    required String token,
    required String placeId,
    String? tenantId,
  }) {
    return _messages(
      token,
      _ChatTarget.place(placeId: placeId, tenantId: tenantId),
    );
  }

  Future<int> markRead({required String token, required String bookingId}) {
    return _markRead(token, _ChatTarget.booking(bookingId));
  }

  Future<int> placeMarkRead({
    required String token,
    required String placeId,
    String? tenantId,
  }) {
    return _markRead(
      token,
      _ChatTarget.place(placeId: placeId, tenantId: tenantId),
    );
  }

  Future<ChatBlockStatus> blockStatus({
    required String token,
    required String bookingId,
  }) {
    return _blockStatus(token, _ChatTarget.booking(bookingId));
  }

  Future<ChatBlockStatus> placeBlockStatus({
    required String token,
    required String placeId,
    String? tenantId,
  }) {
    return _blockStatus(
      token,
      _ChatTarget.place(placeId: placeId, tenantId: tenantId),
    );
  }

  Future<void> blockContact({required String token, required String bookingId}) {
    return _block(token, _ChatTarget.booking(bookingId));
  }

  Future<void> placeBlockContact({
    required String token,
    required String placeId,
    String? tenantId,
  }) {
    return _block(
      token,
      _ChatTarget.place(placeId: placeId, tenantId: tenantId),
    );
  }

  Future<void> unblockContact({required String token, required String bookingId}) {
    return _unblock(token, _ChatTarget.booking(bookingId));
  }

  Future<void> placeUnblockContact({
    required String token,
    required String placeId,
    String? tenantId,
  }) {
    return _unblock(
      token,
      _ChatTarget.place(placeId: placeId, tenantId: tenantId),
    );
  }

  Future<void> clearMessages({
    required String token,
    required String bookingId,
  }) {
    return _clear(token, _ChatTarget.booking(bookingId));
  }

  Future<void> placeClearMessages({
    required String token,
    required String placeId,
    String? tenantId,
  }) {
    return _clear(
      token,
      _ChatTarget.place(placeId: placeId, tenantId: tenantId),
    );
  }

  Future<ChatMessageModel> editMessage({
    required String token,
    required String bookingId,
    required String messageId,
    required String body,
  }) {
    return _edit(token, _ChatTarget.booking(bookingId), messageId, body);
  }

  Future<ChatMessageModel> placeEditMessage({
    required String token,
    required String placeId,
    required String messageId,
    required String body,
    String? tenantId,
  }) {
    return _edit(
      token,
      _ChatTarget.place(placeId: placeId, tenantId: tenantId),
      messageId,
      body,
    );
  }

  Future<void> deleteMessage({
    required String token,
    required String bookingId,
    required String messageId,
  }) {
    return _delete(token, _ChatTarget.booking(bookingId), messageId);
  }

  Future<void> placeDeleteMessage({
    required String token,
    required String placeId,
    required String messageId,
    String? tenantId,
  }) {
    return _delete(
      token,
      _ChatTarget.place(placeId: placeId, tenantId: tenantId),
      messageId,
    );
  }

  Future<ChatMessageModel> send({
    required String token,
    required String bookingId,
    required String body,
  }) {
    return _send(token, _ChatTarget.booking(bookingId), body);
  }

  Future<ChatMessageModel> placeSend({
    required String token,
    required String placeId,
    required String body,
    String? tenantId,
  }) {
    return _send(
      token,
      _ChatTarget.place(placeId: placeId, tenantId: tenantId),
      body,
    );
  }

  Future<List<ChatMessageModel>> _messages(
    String token,
    _ChatTarget target,
  ) async {
    final body = await _apiService.get(target.path('/messages'), token: token);
    final data = body['data'] as Map<String, dynamic>?;
    final items = data?['messages'] as List<dynamic>? ?? const [];
    return items
        .whereType<Map<String, dynamic>>()
        .map(ChatMessageModel.fromJson)
        .toList();
  }

  Future<int> _markRead(String token, _ChatTarget target) async {
    final response = await _apiService.post(
      target.path('/read'),
      const <String, dynamic>{},
      token: token,
    );
    final data = response['data'] as Map<String, dynamic>?;
    final total = data?['total'];
    return total is num ? total.toInt() : 0;
  }

  Future<ChatBlockStatus> _blockStatus(
    String token,
    _ChatTarget target,
  ) async {
    final response = await _apiService.get(
      target.path('/block-status'),
      token: token,
    );
    final data = response['data'] as Map<String, dynamic>? ?? const {};
    return ChatBlockStatus.fromJson(data);
  }

  Future<void> _block(String token, _ChatTarget target) async {
    await _apiService.post(
      target.path('/block'),
      const <String, dynamic>{},
      token: token,
    );
  }

  Future<void> _unblock(String token, _ChatTarget target) async {
    await _apiService.delete(target.path('/block'), token: token);
  }

  Future<void> _clear(String token, _ChatTarget target) async {
    await _apiService.delete(target.path('/messages'), token: token);
  }

  Future<ChatMessageModel> _edit(
    String token,
    _ChatTarget target,
    String messageId,
    String body,
  ) async {
    final response = await _apiService.patch(
      target.path('/messages/$messageId'),
      <String, dynamic>{'body': body},
      token: token,
    );
    final data = response['data'] as Map<String, dynamic>?;
    final message = data?['message'] as Map<String, dynamic>?;
    if (message == null) {
      throw const FormatException('Respons edit pesan tidak valid');
    }
    return ChatMessageModel.fromJson(message);
  }

  Future<void> _delete(
    String token,
    _ChatTarget target,
    String messageId,
  ) async {
    await _apiService.delete(
      target.path('/messages/$messageId'),
      token: token,
    );
  }

  Future<ChatMessageModel> _send(
    String token,
    _ChatTarget target,
    String body,
  ) async {
    final response = await _apiService.post(
      target.path('/messages'),
      <String, dynamic>{'body': body},
      token: token,
    );
    final data = response['data'] as Map<String, dynamic>?;
    final message = data?['message'] as Map<String, dynamic>?;
    if (message == null) {
      throw const FormatException('Respons pesan tidak valid');
    }
    return ChatMessageModel.fromJson(message);
  }
}

/// Alamat API untuk satu percakapan.
class _ChatTarget {
  const _ChatTarget.booking(this.bookingId) : placeId = null, tenantId = null;

  const _ChatTarget.place({required this.placeId, this.tenantId})
    : bookingId = null;

  final String? bookingId;
  final String? placeId;
  final String? tenantId;

  String path(String suffix) {
    if (placeId != null && placeId!.isNotEmpty) {
      final query = tenantId == null || tenantId!.isEmpty
          ? ''
          : '?tenant_id=$tenantId';
      return '/chat/place/$placeId$suffix$query';
    }

    return '/chat/$bookingId$suffix';
  }
}

class ChatBlockStatus {
  const ChatBlockStatus({
    required this.blocked,
    required this.blockedByMe,
    required this.blockedByOther,
  });

  final bool blocked;
  final bool blockedByMe;
  final bool blockedByOther;

  factory ChatBlockStatus.fromJson(Map<String, dynamic> json) {
    return ChatBlockStatus(
      blocked: json['blocked'] == true,
      blockedByMe: json['blocked_by_me'] == true,
      blockedByOther: json['blocked_by_other'] == true,
    );
  }
}
