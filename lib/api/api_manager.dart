import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_application/api/api_constants.dart';
import 'package:news_application/api/end_points.dart';
import 'package:news_application/model/NewsResponse.dart';
import 'package:news_application/model/sourceResponse.dart';

class ApiManager {
  //https://newsapi.org/v2/top-headlines/sources?apiKey=fd291a1579744ea686a81bdf53b1f02c
  static Future<SourceResponse?> getSources() async {
    Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.sourceEndPoint,
        {'apiKey': ApiConstants.apiKey});
   try{
     var response = await http.get(url);
     var bodyString = response.body; //String
     var json = jsonDecode(bodyString); //json
     return SourceResponse.fromJson(json);
     //SourceResponse.fromJson(json);

   }catch(e){
     throw e;
   }
   // SourceResponse.fromJson(jsonDecode(response.body));
  }

  //https://newsapi.org/v2/everything?q=bitcoin&apiKey=fd291a1579744ea686a81bdf53b1f02c
static Future<NewsResponse?> getNewsSourceId(String sourceId)async{
    Uri url = Uri.https(ApiConstants.baseUrl,EndPoints.newsApi,
    {
      'apiKey' :  ApiConstants.apiKey ,
      'sources' : sourceId
    });
   try{
     var response = await http.get(url);
     var responseBody = response.body;
     var json = jsonDecode(responseBody);
     return NewsResponse.fromJson(json);
   }catch(e){
     throw e;
   }

}
}
