import 'package:flutter/material.dart';
import 'package:yemek_tarifi/girissayfasi.dart';
import 'package:yemek_tarifi/saayfa2.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: Anasayfa(),
    );
  }
}

class Anasayfa extends StatefulWidget {

  @override
  State<Anasayfa> createState() => _AnasayfaState();
}

class _AnasayfaState extends State<Anasayfa> {

  @override
  Widget build(BuildContext context) {

    var ekranBilgisi = MediaQuery.of(context);
    final double ekranGenisligi = ekranBilgisi.size.width;
    final double ekranYuksekligi = ekranBilgisi.size.height;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text("yemek tarifi"),
      ),
        body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
                width: ekranGenisligi,
                child: Image.asset("resimler/kofte.jpg")),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: ekranGenisligi/8,
                    child: TextButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(Colors.orange),
                          foregroundColor: WidgetStateProperty.all(Colors.black),
                        ),
                        onPressed: (){
                          print("Beğenildi.");
                        },
                        child: Yazi("Beğen", ekranGenisligi/25),
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    height: ekranGenisligi/8,
                    child: TextButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(Colors.deepOrangeAccent),
                        foregroundColor: WidgetStateProperty.all(Colors.black),
                      ),
                      onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Girissayfasi()));
                      },
                      child: Yazi("Yorum yap", ekranGenisligi/25),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(ekranYuksekligi/100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Koöfte",
                  style: TextStyle(
                    color: Colors.deepOrangeAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: ekranGenisligi/20,
                   ),
                  ),
                  Row(
                    children: [
                      Yazi("Izgara üzerinde pişirme uygun", ekranGenisligi/25),
                      Spacer(),
                      Yazi("8 Ağustos", ekranGenisligi/25),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(ekranGenisligi/100),
              child: Yazi("Uygun bir yoğurma kabı içerisine kıymamızı alalım. Üzerine rendelenmiş ve suyu sıkılmış soğan, küçük küçük kesilmiş sarımsak, yumurta, galeta unu, sıvı yağ, maydanoz, tuz, karabiber ve kimyonu alalım ve malzemelerimiz güzelce karışana kadar yoğuralım."
                "Hazırladığımız harcımızın üzerini streç ile örtelim ve 30 dakika kadar buzdolabında dinlendirelim.", ekranGenisligi/25),
            ),
          ],
        ),
      )
    );
  }
}

class Yazi extends StatelessWidget {

  String icerik;
  double yaziBoyutu;

  Yazi(this.icerik,this.yaziBoyutu);

  @override
  Widget build(BuildContext context) {
    return Text(icerik,
      style: TextStyle(
        fontSize: yaziBoyutu,
      ),
    );
  }
}




