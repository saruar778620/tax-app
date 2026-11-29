class ContactSupportRequestModel {
  const ContactSupportRequestModel({
    required this.topic,
    required this.email,
    required this.message,
  });

  final String topic;
  final String email;
  final String message;
}