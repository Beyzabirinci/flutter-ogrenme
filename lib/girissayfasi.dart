import 'package:flutter/material.dart';

class Girissayfasi extends StatelessWidget {


  @override
  Widget build(BuildContext context) {

    var ekranBilgisi = MediaQuery.of(context);
    final double ekranGenisligi = ekranBilgisi.size.width;
    final double ekranYuksekligi = ekranBilgisi.size.height;


    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: ekranYuksekligi/20),
              child: SizedBox(
                  width: ekranGenisligi/4,
                  height: ekranYuksekligi/6,
                  child: Image.asset("resimler/logo.jpg")),
            ),
            Padding(
              padding: EdgeInsets.all(ekranYuksekligi/30),
              child: TextField(
                decoration: InputDecoration(
                    hintText: "Kullanıcı Adı",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    )
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(ekranYuksekligi/30),
              child: TextField(
                obscureText: true,
                decoration: InputDecoration(
                    hintText: "Şifre",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    )
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(ekranYuksekligi/30),
              child: SizedBox(
                width: ekranGenisligi/1.2,
                height: ekranYuksekligi/12,
                child: ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(Colors.pink),
                    foregroundColor: WidgetStateProperty.all(Colors.white),
                  ),
                  onPressed: (){
                    print("Giriş yapıldı.");
                  },

                  child: Text("GİRİŞ YAP", style: TextStyle(fontSize: ekranGenisligi/25,),
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: (){
                print("Yardım seçildi.");
              },
              child: Text("Yardım?",
                style: TextStyle(
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                  fontSize: ekranGenisligi/30,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
