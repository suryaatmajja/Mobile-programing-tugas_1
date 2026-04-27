import 'package:flutter/material.dart';
import 'package:project_1/page/beranda_page.dart';

class ProfilDetail extends StatelessWidget {
  const ProfilDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile Detail"),
        backgroundColor: Colors.white,
        shape: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Summary:"),
            Text(GlobalData.summary),

            SizedBox(height: 20),

            Text("Pengalaman Kerja:"),
            Text(GlobalData.pengalaman),
          ],
        ),
      ),
    );
  }
}
