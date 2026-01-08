import 'dart:io';
void main() {
  while(true){
    stdout.write('Ketikkan kata (ketik "x" untuk mengakhiri): ');
    String? kata = stdin.readLineSync();

    if (kata == null || kata.isEmpty){
      continue;
    }

    if (kata.toLowerCase() == "x"){
      return;
    }

    String balikKata = kata.split("").reversed.join("");
    String palindrome = kata.toLowerCase() == balikKata.toLowerCase() ? "IYA!" : "BUKAN!";
    int jumlahVokal = 0;

    for(var i = 0; i<kata.length;i++){
      if(['a', 'e', 'i', 'o', 'u'].contains(kata[i])){
        jumlahVokal += 1;
      }
    }
    print('\nAnalisis kata: "$kata"');
    print('- Status Palindrome: ${palindrome}');
    print('- Jumlah Huruf Vokal: ${jumlahVokal}\n');
  }
}