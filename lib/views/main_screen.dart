import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/theme_view_model.dart';
import '../models/theme_model.dart';

class MainScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final themeVM = Provider.of<ThemeViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Chế độ giao diện"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Chế độ hiện tại: ${themeVM.theme == AppTheme.Light ? "Sáng" : "Tối"}',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                themeVM.toggleTheme();
              },
              child: Text('Chuyển đổi chế độ'),
            ),
          ],
        ),
      ),
    );
  }
}
