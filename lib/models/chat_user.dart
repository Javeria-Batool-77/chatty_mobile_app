// We used a json to dart converter here. It created a class containing
// cunstructor, variables and 2 methods.
class ChatUser {
  ChatUser({
    required this.image,
    required this.about,
    required this.name,
    required this.createdAt,
    required this.isOnline,
    required this.id,
    required this.lastActive,
    required this.email,
    required this.pushToken,
  });
  late String image;
  late String about;
  late String name;
  late String createdAt;
  late bool isOnline;
  late String id;
  late String lastActive;
  late String email;
  late String pushToken;

  // This method is to convert data to dart object. 
  // It will be used when we convert the data from firebase server to dart object.
  ChatUser.fromJson(Map<String, dynamic> json) {
    image = json['Image'] ?? '';
    about = json['About'] ?? '';
    name = json['Name'] ?? '';
    createdAt = json['Created_At'] ?? '';
    isOnline = json['Is_Online'] ?? false;
    id = json['ID'] ?? '';
    lastActive = json['Last_Active'] ?? '';
    email = json['Email'] ?? '';
    pushToken = json['Push_Token'] ?? '';
  }

  // This method is to convert the dart object to json.
  // It will be used when we have to store data at firebase server.
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['Image'] = image;
    data['About'] = about;
    data['Name'] = name;
    data['Created_At'] = createdAt;
    data['Is_Online'] = isOnline;
    data['ID'] = id;
    data['Last_Active'] = lastActive;
    data['Email'] = email;
    data['Push_Token'] = pushToken;
    return data;
  }
}