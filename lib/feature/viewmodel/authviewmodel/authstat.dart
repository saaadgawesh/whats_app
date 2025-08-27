abstract class Authstat {}

class Authinitialstate extends Authstat {}

class Registerloading extends Authstat {}

class Registersucces extends Authstat {}

class Registererror extends Authstat {
  final String? message;
  Registererror({this.message});
}

class Loginloading extends Authstat {}

class Loginsucces extends Authstat {}

class Loginerorr extends Authstat {
  final String? message;
  Loginerorr({this.message});
}

// class Currentuserchange extends Authstat {}
