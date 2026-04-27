import 'package:cherry_toast/cherry_toast.dart';
import 'package:cherry_toast/resources/arrays.dart';
import 'package:flutter/material.dart';
// import 'package:project_1/page/profile_page.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPage();
}

class GlobalData {
  static String summary = "";
  static String pengalaman = "";
}

class _BerandaPage extends State<BerandaPage> {
  // List<Widget> _page = [BerandaPage(), ProfilePage()];

  final TextEditingController summaryController = TextEditingController();
  final TextEditingController pengalamanController = TextEditingController();

  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Welcome"),
        shape: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            // ===== INPUT SUMMARY =====
            SizedBox(height: 20),
            Container(
              width: 320,
              height: 60,
              child: TextField(
                controller: summaryController,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: "Summary",
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            SizedBox(height: 20),
            // ===== INPUT PENGALAMAN =====
            Container(
              width: 320,
              height: 80,
              child: TextField(
                controller: pengalamanController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: "Pengalaman Kerja",
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            // ===== Tombol Submit =====
            SizedBox(height: 15),
            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  assetImagepath: AnimatedImage.confirm,
                  buttonsColor: Colors.green,
                  title: AlertTitleText("Apakah kamu yakin?"),
                  content: AlertContentText(
                    "Apakanh kamu akan menambahkan data?",
                  ),

                  // ==== Logic Button Submit ====
                  onConfirmButtonPressed: (ctx) {
                    GlobalData.summary = summaryController.text;
                    GlobalData.pengalaman = pengalamanController.text;

                    CherryToast.success(
                      inheritThemeColors: true,
                      title: Text("Berhasil menambhakan data !"),
                      borderRadius: 0,
                      animationType: AnimationType.fromTop,
                    ).show(context);
                    Navigator.pop(context);
                  },
                );
              },
              child: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Submit",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  assetImagepath: AnimatedImage.warning,
                  buttonsColor: Colors.green,
                  title: AlertTitleText("Apakah kamu yakin?"),
                  content: AlertContentText("Apakah kamu ingin menghapus data"),
                  onConfirmButtonPressed: (ctx) {
                    CherryToast.success(
                      inheritThemeColors: true,
                      title: Text("Berhasil menghapus data"),
                      animationType: AnimationType.fromTop,
                      borderRadius: 0,
                    ).show(context);
                    Navigator.pop(context);
                  },
                );
              },
              child: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Delete",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text("Tutup"),
                      ),
                    ],
                  ),
                );
              },
              child: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Show dialog",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
