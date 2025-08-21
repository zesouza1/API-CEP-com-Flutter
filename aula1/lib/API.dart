import 'package:aula1/modal.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';


Future<Map<String, String>?> consultaCEP(int cep, BuildContext context) async{
  Dio dio = Dio (BaseOptions(
    connectTimeout: Duration(seconds:30),
    receiveTimeout: Duration(minutes:2),
    sendTimeout: Duration(seconds:30),
    validateStatus: (status) => status! < 505,
  ));

  final response = await dio.get('https://brasilapi.com.br/api/cep/v2/$cep');
  if (response.statusCode == 200){
    return{
      'neighborhood': response.data['neighborhood'] ?? '',  // caso nao tenha dado ele retorna em branco '' 
      'city' : response.data['city'] ?? '',
      'street' : response.data['street'] ?? ''

    };
  } else{
    showModalErro(context, 'CEP não encontrado');
  }
}