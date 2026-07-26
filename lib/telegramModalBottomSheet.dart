import 'package:flutter/material.dart';

class TelegramModalBottomSheet extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Color(0xFF2AABEE),
        scaffoldBackgroundColor: Colors.grey.shade100,
      ),
      home: HomePage(),
    );
  }

}

class HomePage extends StatelessWidget{

  const HomePage({super.key});

  void showTelegramBottomSheet(BuildContext context){
    showModalBottomSheet(context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    isDismissible: true,
    builder: (context){
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade400,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          SizedBox(height: 16,),
          bottomItem(context,
          icon: Icons.group_add,
          text: 'Новая группа'),
          bottomItem(context,
          icon: Icons.lock,
          text: 'Закрытая группа'),
          bottomItem(context,
          icon: Icons.person,
          text: 'Профиль'),
          bottomItem(context,
          icon: Icons.contacts,
          text: 'Добавить контакты'),
          bottomItem(context,
          icon: Icons.color_lens,
          text: 'Цвет'),
        ],
      );
    },);
  }
  Widget bottomItem(BuildContext context,{
    required IconData icon,
    required String text
  }){
    return ListTile(
      leading: Icon(icon,size: 24,),
      title: Text(text,style: TextStyle(fontSize: 16),
      ),
      onTap: (){
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$text выбрано'),
        duration:Duration(seconds: 2)
        ),
        );
      },
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Modal Bottom Sheet'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showTelegramBottomSheet(context),
        child: Icon(Icons.add),
        ),
        body: Center(
          child: Text('Список чатов', style: TextStyle(fontSize: 22),),
        ),
    );
  }
}