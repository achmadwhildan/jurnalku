import 'package:flutter/material.dart';
import 'package:jurnalku_app/catatan_sikap.dart';
import 'package:jurnalku_app/dashboard.dart';
import 'package:jurnalku_app/explore.dart';
import 'package:jurnalku_app/exploreDashboard.dart';
import 'package:jurnalku_app/jurnal_pembiasaan.dart';
import 'package:jurnalku_app/panduan.dart';
import 'package:jurnalku_app/pengaturan_akun.dart';
import 'package:jurnalku_app/permintaanSaksi.dart';
import 'package:jurnalku_app/profile_page.dart';
import 'package:jurnalku_app/progress_belajar.dart';

class AppbarPage extends StatelessWidget implements PreferredSizeWidget {
  const AppbarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      automaticallyImplyLeading: false,
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.20),
      title: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Exploredashboard()),
              );
            },
            child: Icon(Icons.home_outlined, color: Colors.grey),
          ),
          Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "Achmad Whildan",
                style: TextStyle(color: Colors.black, fontSize: 14),
              ),
              Text(
                "PPLG XII-5",
                style: TextStyle(color: Colors.black54, fontSize: 12),
              ),
            ],
          ),
          SizedBox(width: 10),
        ],
      ),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 8),
          child: PopupMenuButton(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            onSelected: (value) {
              if (value == "Dashboard") {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Dashboard()),
                );
              } else if (value == "Profil") {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfilePage()),
                );
              } else if (value == "Jelajahi") {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Exploredashboard()),
                );
              } else if (value == "Jurnal Pembiasaan") {
                Navigator.push(context, MaterialPageRoute(builder: (context) => PembiasaanPage())
                );
              } else if (value == "Catatan Sikap") {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CatatanSikap()),
                );
              } else if (value == "Progress") {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProgressBelajar()),
                );
              } else if (value == "Permintaan Saksi") {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Permintaansaksi()),
                );
              } else if (value == "Panduan Penggunaan") {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Panduan()),
                );
              } else if (value == "Pengaturan Akun") {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PengaturanAkun()),
                );
              } else if (value == "Log Out") {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Explore()),
                );
              }
            },

            icon: CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage("assets/images/09486.jpg"),
            ),
            itemBuilder: (context) => [
              _menuItem(Icons.dashboard, "Dashboard"),
              _menuItem(Icons.person, "Profil"),
              _menuItem(Icons.explore, "Jelajahi"),
              PopupMenuItem(child: Divider()),
              _menuItem(Icons.library_books, "Jurnal Pembiasaan"),
              _menuItem(Icons.check_circle, "Permintaan Saksi"),
              _menuItem(Icons.bar_chart, "Progress"),
              _menuItem(Icons.warning, "Catatan Sikap"),
              PopupMenuItem(child: Divider()),
              _menuItem(Icons.menu_book, "Panduan Penggunaan"),
              _menuItem(Icons.settings, "Pengaturan Akun"),
              _menuItem(Icons.logout, "Log Out"),
            ],
          ),
        ),
      ],
    );
  }

  static PopupMenuItem<String> _menuItem(IconData icon, String text) {
    return PopupMenuItem<String>(
      value: text,
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[700]),
          SizedBox(width: 10),
          Text(text),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(60);
}
