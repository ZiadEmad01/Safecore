class UserModel{
  static UserModel?currentuser;
  static const String collectionName="Users";
  String id;
  String name;
  String email;
  UserModel({required this.id,required this.name,required this.email});
  UserModel.fromJson(Map<String,dynamic> json):this(id:json["name"] ,name:json["name"] ,email: json["email"]);
  Map<String,dynamic> toJson()=>{
    "id":id,
    "name":name,
    "email":email,
  };

}