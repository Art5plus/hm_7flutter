import 'package:flutter/material.dart';
import 'package:flutter_application_7/pofilePage.dart';
import 'package:flutter_application_7/registraionPage.dart';

class ResultPage extends StatelessWidget{

  String name;
  String surname;
  String phone;
  String email;
  String login;

  ResultPage({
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
      appBar: AppBar(centerTitle: true,
        title: Text('Данные пользователя'),),
      body: Padding(padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Имя: $name'),
          Text('Фамилия: $surname'),
          Text('Телефон: $phone'),
          Text('Email: $email'),
          Text('Логин: $login'),
          FloatingActionButton.extended(
            onPressed: (){
            showDialog(
              context: context, 
            builder: (BuildContext context){
              return AlertDialog(
                title: Text('Потвеждение данных'),
                content: Text('Все ли правильно? Если да, то нажмите ОК'),
                actions: [
                  TextButton(
                    onPressed: (){
                  Navigator.push(context, 
                  MaterialPageRoute(builder: (_) => RegistraionPage(),),);
                }, child: Text('Назад'),
                ),
                TextButton(onPressed: (){
                  Navigator.push(context, 
                  MaterialPageRoute(builder: (_) => ProfilePage(name: name, surname: surname, phone: phone, email: email, login: login)));
                }, child: Text('Ок'))
                ],
              );
            },
            );
          },
          icon: Icon(Icons.check),
          label:  Text('Потвеждение', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
          )
        ],
      ),),
    );
  }
}