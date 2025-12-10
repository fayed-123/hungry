import 'package:dio/dio.dart';
import 'package:hungry_app/core/network/api_error.dart';

class ApiExceptions{

  static ApiError handelError(DioException error){

    final statusCode=error.response?.statusCode;
    final data=error.response?.data;

    if(data is Map<String,dynamic> && data != null){
      return ApiError(message: data['message'], statusCode: statusCode);

    }
    if(statusCode==302){
      throw ApiError(message: "The Email is Already Taken");
    }
    
    print(statusCode);
    print(data);

    switch(error.type){
      case DioExceptionType.connectionTimeout:
        return ApiError(message: "Connection Timeout");
      case DioExceptionType.sendTimeout:
        return ApiError(message: "Request Timeout");
      case DioExceptionType.receiveTimeout:
        return ApiError(message: "Response Timeout");
      case DioExceptionType.badResponse:
        return ApiError(message: "Bad Response");
      default:
        return ApiError(message: "unexpected error occurred, please try again later");
      
    }

  }

}