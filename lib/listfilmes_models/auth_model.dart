class GuestSessionModel {
  final bool? success;
  final String? guestSessionId;
  final String? expiresAt;

  const GuestSessionModel({
    required this.success,
    required this.guestSessionId,
    required this.expiresAt
  });

  factory GuestSessionModel.fromJson(Map json) {
    return GuestSessionModel(
      success: json['success'] ?? '',
      guestSessionId: json['guest_session_id'] ?? '',
      expiresAt: json['expires_at'] ?? ''
    );
  }
}