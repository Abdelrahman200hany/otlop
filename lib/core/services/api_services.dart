import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class ApiServices {
  final Dio _dio;
  // Replace with your API base URL
  final String _baseUrl = 'https://cd82-156-223-204-247.ngrok-free.app/';
  final String _path = 'api/v1/';

  ApiServices(this._dio);

  Future<Response> post({
    @required String? token,
    required String endPoint,
    required Map<String, dynamic> data,
  }) async {
    Map<String, String> headers = {};
    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    Response response = await _dio.post(
      '$_baseUrl$_path$endPoint',
      data: data,
      options: Options(headers: headers),
    );
    return response;
  }

  // Future<Response> get({required String endPoint}) async {
  //   Response response = await _dio.get('$_baseUrl$_path$endPoint');
  //   return response;
  // }
  // }

  Future<Response> get({String? token, required String endPoint}) async {
    Map<String, String> headers = {};

    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }

    Response response = await _dio.get(
      '$_baseUrl$_path$endPoint',
      options: Options(headers: headers),
    );

    return response;
  }
}

// class ApiRequest {
//   final Dio dio;
//   ApiRequest(
//     this.dio,
//   );
//   // to get data form Api
//   Future<Response> get({required String url}) async {
//     try {
//       Response response = await dio.get(url);

//       return response;
//     } on DioException catch (e) {
//       throw (e);
//     } catch (e) {
//       throw Exception('oops there was an error ');
//     }
//   }

// // to write or put new data to Api
//   Future<Response> post(
//       {required String url,
//       @required dynamic body,
//       @required String? token}) async {
//     Map<String, String> headers = {};
//     if (token != null) {
//       headers.addAll({'Authorization': 'Bearer $token'});
//     }
//     try {
//       Response response = await dio.post(
//         (url),
//         data: body,
//         options: Options(
//           headers: headers,
//         ),
//       );

//       return response;
//     } on DioException {
//       throw Exception(' there wan an error in api ');
//     } catch (e) {
//       throw Exception(' there wan an error in api ');
//     }
//   }

//   // to update  data to Api

//   Future<Response> put(
//       {required String url,
//       @required dynamic body,
//       @required String? token}) async {
//     Map<String, String> headers = {};
//     if (token != null) {
//       headers.addAll({'Authorization': 'Bearer $token'});
//     }
//     print('url=$url body=$body');
//     try {
//       Response response = await dio.put(
//         (url),
//         data: body,
//         options: Options(
//           headers: headers,
//         ),
//       );
//       print(response);

//       return response;
//     } on DioException {
//       throw Exception(' there wan an error in api ');
//     } catch (e) {
//       throw Exception(' there wan an error in api ');
//     }
//   }
// }
