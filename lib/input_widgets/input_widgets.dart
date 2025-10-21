import 'package:flutter/material.dart';

class InputWidgets extends StatefulWidget {
  const InputWidgets({super.key});

  @override
  State<InputWidgets> createState() => _InputWidgetsState();
}

class _InputWidgetsState extends State<InputWidgets> {
  final TextEditingController _namaTextController = TextEditingController();
  
  // Flag untuk switch
  bool ligthOn = false;

  // Flag untuk CheckBox
  bool agree = false;

  // Flag untuk Radio
  String? language;

// Menghapus Controller ketika halaman / widgetnya 
//sudah tidak digunakan
// agar tidak terjadi kebocoran memori (memory leak)
  @override
  void dispose() {
    _namaTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Belajar Input Widget"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 40, left: 20, right: 20),
            child: TextField(
              controller: _namaTextController,
               decoration: InputDecoration(
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100)
                ),
                fillColor: Colors.grey[500],
                hintText: ("Masukan Nama Anda..."),
                hintStyle: TextStyle(
                  fontSize: 20,
                  color: Colors.grey[200]
                ),
                contentPadding: EdgeInsets.all(20)
              ),
            ),
          ),
          SizedBox(height: 20),
          FilledButton.tonal(
            onPressed: () {
              showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  content: Text("Hallo, ${_namaTextController.text}"),
                  backgroundColor: Colors.blue,
                );
              }
              );
          }, child: Text("Submit")
          ),

          SizedBox(height: 30),

          // Switch
          Switch
          (value: ligthOn, 
          onChanged: (bool value) {
            setState(() {
              ligthOn = value;
            });

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(ligthOn ? 'Ligth On' : 'Ligth Off'),
              duration: const Duration(seconds: 1),
              ),
              );
          }),

          SizedBox(height: 30),

          ListTile(
            leading: Checkbox(
            value: agree, 
            onChanged: (bool? value) {
            setState(() {
            agree = value!;
            });
            },
            ),
              title: Text("Agree/Disagree"),
          ),

          SizedBox(height: 30,),

          // Radio
RadioGroup(onChanged: (String? value) {
              setState(() {
                language = value;
              });

              ScaffoldMessenger.of(context).showSnackBar(
              SnackBar
              (content: Text("$language selected"),
              duration: const Duration(seconds: 1),
              ),
              );
            },
             child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('Selected: $language'),
          const ListTile(
            title: Text('Dart'),
            leading: Radio(value: "Dart"),
          ),
          const ListTile(
            title: Text('JavaScript'),
            leading: Radio(value: "Javascript"),
          ),
        ],
      ),)
          
        ],
      ),
    );
  }
}