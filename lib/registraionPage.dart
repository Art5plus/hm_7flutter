import 'package:flutter/material.dart';
import 'package:flutter_application_7/resultPage.dart';

class RegistraionPage extends StatefulWidget {
  @override
  State<RegistraionPage> createState() => RegistraionPageState(); 

}

class RegistraionPageState extends State<RegistraionPage>{

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final surnameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final loginController = TextEditingController();
  final passwordController = TextEditingController();
  final passwordController_2 = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    surnameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    loginController.dispose();
    passwordController.dispose();
    passwordController_2.dispose();
    super.dispose();
  }

  void submitForm(){
    if(formKey.currentState!.validate()){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Успешно зарегистрирован'))
      );
      Navigator.push(context,
      MaterialPageRoute(builder: (_) => ResultPage(
      name: nameController.text,
      surname: surnameController.text, 
      phone: phoneController.text, 
      email: emailController.text, 
      login: loginController.text),
      ),
      );
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Регистрация пользователя'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              buildTextField(
                controller: nameController, 
                label: 'Имя', 
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'Введите имя';
                  }
                  if(!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)){
                    return 'Только буквы';
                  }
                  return null;
                },
                ),
              SizedBox(height: 8),
              buildTextField(
                controller: surnameController, 
                label: 'Фамилия', 
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'Введите Фамилию';
                  }
                  if(!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)){
                    return 'Только буквы';
                  }
                  return null;
                },
                ),
                SizedBox(height: 8,),
                buildTextField(
                controller: phoneController, 
                label: 'Номер телефона', 
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'Введите номер телефона';
                  }
                  if(!RegExp(r'^[0-9]+$').hasMatch(value)){
                    return 'Только цифры';
                  }
                  return null;
                },
                ),
                SizedBox(height: 8,),
                buildTextField(
                controller: emailController, 
                label: 'email', 
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'Введите email';
                  }
                  return null;
                },
                ),
                buildTextField(
                controller: loginController, 
                label: 'Логин', 
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'Введите Логин';
                  }
                  if(!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)){
                    return 'Только буквы';
                  }
                  return null;
                },
                ),
                buildTextField(controller: passwordController, 
                label: 'Пароль', 
                validator:(value){
                  if (value == null || value.isEmpty){
                    return 'Введите пароль';
                  }
                  return null;

                },),
                buildTextField(
                controller: passwordController_2, 
                label: 'Пароль', 
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'Введите пароль еще раз';
                  }
                  if(value != passwordController.text){
                    return 'Пароль должен быть индентичным';
                  }
                  return null;
                }
                ),
                ElevatedButton(style: ElevatedButton.styleFrom(maximumSize: Size.fromHeight(48)),
                  onPressed: submitForm ,
                  child: 
                  Text('Зарегистрироваться', 
                  style: TextStyle(
                    fontWeight: FontWeight.bold,),
               )
              )
            ],
          )),
      ),
    );
  }
  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    required String? Function(String?) validator,
  }){
    return Padding(padding: EdgeInsets.only(bottom: 16),
    child: TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(),
      ),
      validator: validator,
    ),
    );
  }
}
