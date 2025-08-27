class apimanager {
  static const String baseurl = '';

  static const String paymentonlineid = '5256314';

  static const String apikey =
      'ZXlKaGJHY2lPaUpJVXpVeE1pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SmpiR0Z6Y3lJNklrMWxjbU5vWVc1MElpd2ljSEp2Wm1sc1pWOXdheUk2TVRBM01UazJOeXdpYm1GdFpTSTZJbWx1YVhScFlXd2lmUS5XOUlTQmdpYlZpSzFGTDVBVGx3eldRVDJ4eTVqd2VoVkdyTjZHcDhoRzhMTDZEZG9IMnF5TlhoZ2cwbVZzQU1hR1U2X2ZsS2xzRFdZTWFyOW1sWkZEdw==';
}

// class AuthapiRmotDataSourc extends authremotedatatsource {
//   final Dio dio = Dio(BaseOptions(baseUrl: Apiconstant.basurl));
//   Future<Registerresponcemodel> register(registerrequestmodel request) async {
//     final responce = await dio.post(
//       Apiconstant.registerendpoint,
//       data: request.toJson(),
//     );

//     return Registerresponcemodel.fromJson(responce.data);
//   }
