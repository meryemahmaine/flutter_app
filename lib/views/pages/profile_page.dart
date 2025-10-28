import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  TextEditingController controller = TextEditingController();
  bool? ischecked = false;
  bool isSwitched = false;
  double silderValue = 0.0;
  String? menuItem="select_one";
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DropdownButton(
            value: menuItem,
            items: [
               DropdownMenuItem(value: 'select_one', child: Text("select one")),
              DropdownMenuItem(value: 'e1', child: Text("element 1")),
              DropdownMenuItem(value: 'e2', child: Text("element 2")),
              DropdownMenuItem(value: 'e3', child: Text("element 3")),
              DropdownMenuItem(value: 'e4', child: Text("element 4")),
            ],
            onChanged: (String? value) {
              setState(() {
                menuItem = value;
              });
            },
          ),
          TextField(
            controller: controller,
            decoration: InputDecoration(border: OutlineInputBorder()),
            onEditingComplete: () {
              setState(() {});
            },
          ),

          Text(controller.text),
          CheckboxListTile.adaptive(
            title: Text("click here"),
            value: ischecked,
            onChanged: (bool? value) {
              setState(() {
                ischecked = value;
              });
            },
          ),
          SwitchListTile.adaptive(
            title: Text('switch me'),
            value: isSwitched,
            onChanged: (bool value) {
              setState(() {
                isSwitched = value;
              });
            },
          ),
          Slider.adaptive(
            value: silderValue,
            onChanged: (double value) {
              setState(() {
                silderValue = value;
              });
            },
          ),
          InkWell(
            splashColor: Colors.teal,
            onTap: () {
              print('image selected');
            },
            child: Container(
              height: 50,
              width: double.infinity,
              color: Colors.white12,
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              foregroundColor: Colors.white,
            ),
            child: Text("click me"),
          ),
        ],
      ),
    );
  }
}
