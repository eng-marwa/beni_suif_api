import 'package:beni_suif_api/models/request/login_request_body.dart';
import 'package:beni_suif_api/models/response/login_response.dart';
import 'package:beni_suif_api/network/api_result.dart';
import 'package:beni_suif_api/network/api_service.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: FutureBuilder<ApiResult<LoginResponse>>(
            future: ApiService.instance.login(LoginRequestBody('emilys', 'emilyspass')),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
               ApiResult result = snapshot.data!;
               if(result is Success<LoginResponse>){
                 return Text('email ${result.data?.email?? 'No data found'}');
               }else{
                 return Text((result as Failure<LoginResponse>).exception.message);
               }
              } else if (snapshot.hasError) {
                return Text(snapshot.error.toString());
              } else {
                return CircularProgressIndicator();
              }
            },
          ),
        ),
      ),
    );
  }
}
