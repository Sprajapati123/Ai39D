class UserModel {
  String id;
  String fname;
  String lname;
  String email;

  UserModel({
    required this.id,
    required this.fname,
    required this.lname,
    required this.email,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': this.id,
      'fname': this.fname,
      'lname': this.lname,
      'email': this.email,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as String,
      fname: map['fname'] as String,
      lname: map['lname'] as String,
      email: map['email'] as String,
    );
  }
}


