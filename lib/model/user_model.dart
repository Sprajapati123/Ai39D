class UserModel {
  String id;
  String name;
  String contact ;
  String email;
  String address;


  UserModel({
    required this.id,
    required this.name,
    required this.contact,
    required this.email,
    required this.address,
  });



  Map<String, dynamic> toMap() {
    return {
      'id': this.id,
      'name': this.name,
      'contact': this.contact,
      'email': this.email,
      'address': this.address,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as String,
      name: map['name'] as String,
      contact: map['contact'] as String,
      email: map['email'] as String,
      address: map['address'] as String,
    );
  }
}


