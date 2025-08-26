import 'package:canteen_feed/Screens/Admin/registeration_screen.dart';
import 'package:flutter/material.dart';

class AdminHome extends StatefulWidget {
  const AdminHome({super.key});

  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {
  int _selectedIntex = 0;

  void _onItemTaped(int intex) {
    setState(() {
      _selectedIntex = intex;
    });
  }

  final List<Widget> _page = [const Home(), const RegisterationScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _page[_selectedIntex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIntex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTaped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.app_registration_outlined), label: "Register")
        ],
      ),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  DateTime? _selectedDate;

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime(2050));

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(_selectedDate == null
                  ? "Select a Date"
                  : "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}"),
              SizedBox(
                width: 20,
              ),
              ElevatedButton(
                  onPressed: () => _pickDate(context),
                  child: Text("Pick a Date")),
            ],
          ),
        )
      ],
    ));
  }
}
