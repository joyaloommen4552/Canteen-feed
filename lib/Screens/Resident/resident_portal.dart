import 'package:flutter/material.dart';

class ResidentPortal extends StatefulWidget {
  const ResidentPortal({super.key});

  @override
  State<ResidentPortal> createState() => _ResidentPortalState();
}

class _ResidentPortalState extends State<ResidentPortal> {
  bool isBreakfast = false;
  bool isLunch = false;
  bool isTea = false;
  bool isDinner = false;

  DateTime? selectedDate;

  Future<void> _selectDate(BuildContext context) async {
    DateTime now = DateTime.now();

    bool after10pm = now.hour >= 22;

    DateTime firstAvailableDate =
        after10pm ? now.add(Duration(days: 2)) : now.add(Duration(days: 1));
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: firstAvailableDate,
      firstDate: firstAvailableDate,
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          Container(
              padding: EdgeInsets.fromLTRB(20, 20, 0, 0),
              margin: EdgeInsets.symmetric(
                horizontal: 20,
              ),
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: const Color(0xFFE0CF9C),
                  borderRadius: BorderRadius.circular(12)),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hi",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 40),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(
                        "Joyal",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                    )
                  ])),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                selectedDate == null
                    ? ""
                    : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 19,
                    fontWeight: FontWeight.bold),
              ),
              ElevatedButton(
                  onPressed: () => _selectDate(context),
                  child: Text("Select Date")),
            ],
          ),
          SizedBox(
            height: 15,
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(5),
              margin: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                  color: const Color.fromARGB(122, 244, 244, 239),
                  borderRadius: BorderRadius.circular(12)),
              width: double.infinity,
              child: SingleChildScrollView(
                  child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        backgroundImage:
                            AssetImage("assets/images/breakfast.jpeg"),
                        radius: 38,
                      ),
                      Text(
                        "Breakfast",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      Checkbox(
                          value: isBreakfast,
                          onChanged: (value) {
                            setState(() {
                              isBreakfast = !isBreakfast;
                            });
                          })
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        backgroundImage:
                            AssetImage("assets/images/lunch.webp"),
                        radius: 38,
                      ),
                      Text(
                        "Lunch",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      Checkbox(
                          value: isLunch,
                          onChanged: (value) {
                            setState(() {
                              isLunch = !isLunch;
                            });
                          })
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        backgroundImage: AssetImage("assets/images/tea.jpg"),
                        radius: 38,
                      ),
                      Text(
                        "Tea & Snacks",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      Checkbox(
                          value: isTea,
                          onChanged: (value) {
                            setState(() {
                              isTea = !isTea;
                            });
                          })
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        backgroundImage:
                            AssetImage("assets/images/dinner.jpeg"),
                        radius: 38,
                      ),
                      Text(
                        "Dinner",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      Checkbox(
                          value: isDinner,
                          onChanged: (value) {
                            setState(() {
                              isDinner = !isDinner;
                            });
                          })
                    ],
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                              horizontal: 24, vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30))),
                      onPressed: selectedDate == null ? null : () {},
                      child: Text(
                        selectedDate == null
                            ? "Select A date First"
                            : "Add Menu :- ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                        style: TextStyle(
                            fontSize: 16,
                            // color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ))
                ],
              )),
            ),
          ),
        ],
      ),
    );
  }
}
