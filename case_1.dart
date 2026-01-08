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
      dataTidakLengkap.add("- Data $nama tidak lengkap, dilewati...\n");
      return; // continue to next data
    }

    DateTime dateUltah = DateTime.parse(ultah);

    if( dateUltah.month == now.month) {
      totalUltah += 1;
      int umur = now.year - dateUltah.year;

      dataUltah.add("$totalUltah. Riser $nama: Wah, lagi ultah nih! Umurnya sekarang $umur tahun.\n");
    }
  });

  if (dataUltah.length == 0){
    dataUltah.add("- Tidak ada yang berulang tahun di bulan $bulanSekarang\n");
  }
  
  String judul = "📅 DAFTAR ULANG TAHUN BULAN ${bulanSekarang.toUpperCase()}\n";
  String separator = "${'-' * 50}\n";
  String ringkasan = "(Total ada $totalUltah teman yang harus kamu hubungi!)";

  print("$judul${dataUltah.join('')}${dataTidakLengkap.join('')}$separator$ringkasan");
}