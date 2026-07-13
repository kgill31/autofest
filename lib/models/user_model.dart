class UserModel{
  final String uid;
  final String name;
  final String email;
  final String phone;
  final String state;
  final String city;
  final String profileImage;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.phone,
    required String this.state,
    required this.city,
    required this.profileImage,
});
//Create a UserModel from a Map
  factory UserModel.fromMap(Map<String, dynamic> map, String uid ) {
    return UserModel(
      uid: uid,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      state: map['state'] ?? '',
      city: map['city'] ?? '',
      profileImage: map['profileImage'] ?? '',
    );
  }

  Map<String, dynamic> toMap(){
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'state':state,
      'city': city,
      'profileImage': profileImage,
    };
  }

}