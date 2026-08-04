import 'package:listfilmes/listfilmes_models/auth_model.dart';
import 'package:dio/dio.dart';
import 'package:listfilmes/listfilmes_services/auth_service.dart';

final _dio = Dio(options);

Future<GuestSessionModel> createGuestSession() async {
  try {
    Response response = await _dio.get('/authentication/guest_session/new');
    Map<String, dynamic> json = response.data;
    GuestSessionModel guestSessionInfo = GuestSessionModel.fromJson(json);
    return guestSessionInfo;
  } catch (e) {
    throw Exception('Falha ao criar sessão de convidado: $e');
  }
}