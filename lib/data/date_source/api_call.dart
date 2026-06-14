import 'package:dio/dio.dart';
import 'package:flutter_application_project/data/model/model_add_flats.dart';
import 'package:flutter_application_project/data/model/model_add_to_favorites.dart';
import 'package:flutter_application_project/data/model/model_all_flats.dart';
import 'package:flutter_application_project/data/model/model_approve_request.dart';
import 'package:flutter_application_project/data/model/model_book_flat.dart';
import 'package:flutter_application_project/data/model/model_cancel_request.dart';
import 'package:flutter_application_project/data/model/model_delete_flat.dart';
import 'package:flutter_application_project/data/model/model_delete_from_favorites.dart';
import 'package:flutter_application_project/data/model/model_edit_booking.dart';
import 'package:flutter_application_project/data/model/model_id_flat.dart';
import 'package:flutter_application_project/data/model/model_login.dart';
import 'package:flutter_application_project/data/model/model_logout.dart';
import 'package:flutter_application_project/data/model/model_my_flats.dart';
import 'package:flutter_application_project/data/model/model_rating_flat.dart';
import 'package:flutter_application_project/data/model/model_reject_request.dart';
import 'package:flutter_application_project/data/model/model_reply_to_edit.dart';
import 'package:flutter_application_project/data/model/model_show_favorites.dart';
import 'package:flutter_application_project/data/model/model_show_requests.dart';
import 'package:flutter_application_project/data/model/model_sign_in.dart';
import 'package:flutter_application_project/data/model/model_user.dart';
import 'package:get_storage/get_storage.dart';
import 'package:retrofit/retrofit.dart';

part 'api_call.g.dart';

@RestApi(baseUrl: 'http://172.20.10.3:8000/api/')
abstract class ApiCall {
  factory ApiCall(Dio dio, {String? baseUrl}) = _ApiCall;

  @POST('register')
  @MultiPart()
  Future<model_sign_in> createNewUser(@Body() FormData body);

  @POST('login')
  Future<model_login> login(@Body() Map<String, dynamic> body);

  @POST('/flats')
  @MultiPart()
  Future<model_add_flats> addapartmant(@Body() FormData body);

  @GET('/all-flats')
  Future<List<model_all_flats>> showAllFlat();

  @GET('/my_flats')
  Future<List<model_my_flats>> showMyFlat();

  @GET('/favorites')
  Future<List<model_show_favorites>> showFavFlat();

  @POST('/logout')
  Future<model_logout> logout(@Body() Map<String, dynamic> body);

  @GET('/flats/{id}')
  Future<model_id_flat> showSpecificFlat(@Path('id') int id);

  @POST('/favorites/{flat}')
  Future<model_add_to_favorites> addFavorite(@Path('flat') int flatId);
  // حذف من المفضلة
  @DELETE('/favorites/{flat}')
  Future<model_delete_from_favorites> removeFavorite(@Path('flat') int flatId);

  @DELETE('/flats/{id}')
  Future<model_delete_flat> removeFlat(@Path('id') int id);

  @GET('/my/bookings')
  Future<List<model_show_requests>> showMyBook();

  @POST('/bookings/{id}/cancel')
  Future<model_cancel_request> cancelBook(@Path('id') int id);

  @POST('/bookings/{id}/edit')
  Future<model_edit_booking> editBook(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  @POST('/flats/{flatId}/book')
  Future<model_book_flat> bookFlat(
    @Path('flatId') int flatId,
    @Body() Map<String, dynamic> body,
  );

  @GET('/flats/filter')
  Future<List<model_all_flats>> filterFlats(
    @Queries() Map<String, dynamic> queries,
  );

  @GET('/for-me/requests')
  Future<List<model_show_requests>> showMyFlatRequest();

  @POST('/bookings/{id}/approve')
  Future<model_approve_request> approveBook(@Path('id') int id);

  @POST('/bookings/{id}/reject')
  Future<model_reject_request> rejectBook(@Path('id') int id);

  @GET('/user')
  Future<model_user> user();

  @POST('bookings/{id}/rate')
  Future<model_rating_flat> rateBook(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  @POST('/reply-to-edit/{id}')
  Future<model_reply_to_edit> replyToEdit(
  @Path('id') int id,
  @Body() Map<String, dynamic> body,
);

}

Dio whathappens() {
  final box = GetStorage();
  String? token = box.read('token');

  print('TOKEN => $token');

  Dio dio = Dio(BaseOptions(
    headers: {
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    },
    validateStatus: (status) => true, // 🔴 مهم
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
  ));

  dio.interceptors.add(LogInterceptor(
    requestBody: true,
    responseBody: true,
    error: true,
  ));

  return dio;
}
