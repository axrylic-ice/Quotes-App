import 'package:flutter/material.dart';
import 'package:csv/csv.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<List<dynamic>> quotes = [];
  int index = 0;

  void loadcsv() async {
    final rawData = await rootBundle.loadString("Assets/qt.csv");
    List<List<dynamic>> data = const CsvToListConverter().convert(rawData);
    setState(() {
      quotes = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    loadcsv();
    return Scaffold(
      backgroundColor: const Color.fromRGBO(9, 8, 24, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(34, 24, 65, 1),
        title: const Text(
          "Quotes",
          style: TextStyle(
            color: Color.fromRGBO(55, 14, 205, 1),
            fontSize: 40,
            fontStyle: FontStyle.italic,
          ),
        ),
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(40),
            bottomRight: Radius.circular(40),
            topLeft: Radius.circular(35),
            topRight: Radius.circular(35),
          ),
        ),
      ),
      body: Container(
          margin: const EdgeInsets.fromLTRB(20, 90, 20, 0),
          height: 280,
          width: 410,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                'Assets/img1.jpeg',
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                Text(
                  "${quotes[index][0]}",
                  style: const TextStyle(
                    fontSize: 25,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "~ ${quotes[index][1]}",
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 50),
                IconButton(
                  onPressed: () async {
                    await Share.share(
                         "${quotes[index][0]} ~ ${quotes[index][1]}");
                  },
                  icon: const Icon(Icons.share, color: Colors.white),
                )
              ])),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            index += 1;
          });
          if (index > quotes.length - 1) {
            index = 0;
          } else {
            setState(() {
              quotes = quotes;
            });
          }
        },
        backgroundColor: const Color.fromRGBO(30, 37, 46, 1),
        shape: const CircleBorder(),
        elevation: 10,
        child: const Icon(
          Icons.add,
          color: Color.fromRGBO(55, 14, 205, 1),
          size: 40,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
