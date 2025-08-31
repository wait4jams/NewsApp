import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import 'my_exception.dart';

class ApiHelper{
  Future getApi({required String url})async{
    try{
      http.Response response = await http.get(Uri.parse(url));
      return returnResponse(response);
    }on SocketException catch(e){
      throw NoInternetException(msg: "No Internet Connection");
    }
    catch(e){
      throw MyException(title: "Something went wrong", message: e.toString());
    }
  }


  dynamic returnResponse(http.Response response){
    switch(response.statusCode){
      case 200:{
        return jsonDecode(response.body);
      }
      case 400:{
        throw BadRequestException(
          msg:"Bad Request:${response.body}"
        );
      }
      case 401:
        {
          throw UnauthorizedException(
            msg:"Unauthorized:${response.body}"
          );
        }
      case 404:
        {
          throw NotFoundException(
            msg:"Not Found:${response.body}"
          );
        }
        case 500:
       default: {
      throw ServerException(
          msg:"Server Error:${response.body}"
      );
    }
    }
  }
}