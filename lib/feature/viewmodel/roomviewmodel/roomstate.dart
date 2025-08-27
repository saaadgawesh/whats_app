abstract class Roomstate {}

class Initialroomstat extends Roomstate {}

class Loadingcreatroomstat extends Roomstate {}

class Sucssescreatroomstat extends Roomstate {}

class Errorcreatroomstat extends Roomstate {
  final String messaage;

  Errorcreatroomstat({required this.messaage});
}

class Loadingetroomstat extends Roomstate {}

class Sucssesetroomstat extends Roomstate {}

class Errorgetroomstat extends Roomstate {
  final String messaage;

  Errorgetroomstat({required this.messaage});
}
