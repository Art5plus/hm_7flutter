import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget{

String name;
  String surname;
  String phone;
  String email;
  String login;

  ProfilePage({
    super.key,
    required this.name,
    required this.surname,
    required this.phone,
    required this.email,
    required this.login,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Данные пользователя'),
      centerTitle: true,),
      body: Padding(padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 40,
            child: Icon(Icons.add_a_photo),
            backgroundColor: Color(0xFF2AABEE),
            
          ),
          Row(children: [Icon(Icons.person, color: Color(0xFF2AABEE),),
          Text('Имя: $name')],),
          SizedBox(height: 10),
          Row(children: [Icon(Icons.person_pin_circle, color: Color(0xFF2AABEE)),
          Text('Фамилия: $surname')],),
          SizedBox(height: 10),
          Row(children: [Icon(Icons.phone, color: Color(0xFF2AABEE)),
          Text('Телефон: $phone')],),
          SizedBox(height: 10),
          Row(children: [Icon(Icons.email, color: Color(0xFF2AABEE)),
          Text('Email: $email')],),
          SizedBox(height: 10),
          Row(children: [Icon(Icons.person_pin, color: Color(0xFF2AABEE)),
          Text('Login: $login')],),
        ],
      ),
      ),
    );
  }

}