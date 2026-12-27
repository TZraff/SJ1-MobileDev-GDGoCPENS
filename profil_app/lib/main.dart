import 'package:material_ui/material_ui.dart';
import 'halo.dart';
import 'profil.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Profil Saya',
      debugShowCheckedModeBanner: false,
      home: MyHomePage(title: 'Profil Peserta'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final inisial = profilUtama.nama.isNotEmpty
        ? profilUtama.nama[0].toUpperCase()
        : '?';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFD8F3DC),
        centerTitle: true,
        elevation: 0,
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(221, 17, 59, 2),
          ),
        ),
      ),
      body: Center(
        child: Card(
          color: Colors.white,
          elevation: 4,
          margin: const EdgeInsets.all(24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0)
          ),
          child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 48,
                backgroundColor: const Color.fromARGB(255, 6, 180, 104),
                child: Text(
                  inisial,
                  style: const TextStyle(
                    fontSize: 44,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.only(top: 20),

                child: Text(
                profilUtama.nama,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color.fromRGBO(17, 59, 2, 0.867),
                ),
              ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 6),
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F7EE),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFA7E3C1)), // garis tepi halus

                ),
                child: Text(
                profilUtama.programStudi,
                style: const TextStyle(
                  fontSize:16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1B5E20),
                ),
              ),
              ),
              
              Container ( 
                padding: EdgeInsets.symmetric(vertical: 10),

                child: Text(
                'Semester ${profilUtama.semester}',
                style: const TextStyle(
                  fontSize: 18,
                ),
              ),),
              Text(
                buatSapaan(profilUtama.nama.split(' ').first),
                style: const TextStyle(
                  fontSize: 18, 
                  color: Color(0xFF0F9D58)
                  ),
              ),
              Text(
                profilUtama.minat.join(' | '),
              ),
            ],
          ),
        ),
        ),
        
      ),
    );
  }
}
