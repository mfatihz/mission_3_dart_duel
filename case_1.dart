void main() {

  List<Map<String, dynamic>> teman = [
    {'nama': 'Andi', 'ultah': '2000-01-30'},
    {'nama': 'Budi', 'ultah': '1999-11-01'},
    {'nama': 'Cinta', 'ultah': null},
    {'nama': 'Dian', 'ultah': '2005-01-19'},
    {'nama': 'Edi', 'ultah': null},
  ];
  
  DateTime now = DateTime.now();
  
  String bulanSekarang = [
    'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
    'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
  ][now.month - 1];
  
  int totalUltah = 0;
  var dataUltah = [];
  var dataTidakLengkap = [];
  
  teman.forEach((data){
    String? nama = data['nama'];
    String? ultah = data['ultah'];
    
    if(ultah == null || ultah.isEmpty){
      dataTidakLengkap.add("- Data $nama tidak lengkap, dilewati...");
      return; // continue to next data
    }

    DateTime dateUltah = DateTime.parse(ultah);

    if( dateUltah.month == now.month) {
      totalUltah += 1;
      dataUltah.add("$totalUltah. Riser $nama: Wah, lagi ultah nih! Umurnya sekarang ${now.year - dateUltah.year} tahun.");
    }
  });
  
  String judul = "📅 DAFTAR ULANG TAHUN BULAN ${bulanSekarang.toUpperCase()}";
  String separator = "${'-' * 50}";
  String ringkasan = "(Total ada $totalUltah teman yang harus kamu hubungi!)";

  if (dataUltah.length == 0){
    dataUltah.add("- Tidak ada yang berulang tahun di bulan $bulanSekarang");
  }

  print("$judul\n${dataUltah.join("\n")}${dataTidakLengkap.length > 0 ? "\n" : ""}${dataTidakLengkap.join("\n")}\n$separator\n$ringkasan");
}