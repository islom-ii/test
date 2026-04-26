import 'dart:io';
import 'Quiz2.dart';

class Viktorina {
  int ochki = 0;
  
  List<Vopros> spisok = [
    ObichniyVopros('проверка ?', ['да', 'нет', 'незнаю'], 0, Slozhnost.legkiy),
    DaNetVopros('2+3=4?', true, Slozhnost.legkiy),
    ObichniyVopros('сколько будет 5 + 3?', ['5', '8', '99999'], 1, Slozhnost.slozhniy),
  ];
  void nachalo() {
    print('твой имия ?');
    String? imya = stdin.readLineSync();
    print('зраствуйте , $imya! готов . как ностроеня  , спиши 0.');

    for (int i = 0; i < spisok.length; i++) {
      var tekushiyVopros = spisok[i];
      tekushiyVopros.pokaziVopros(); 
      stdout.write('какой ответ?: ');
      String? vvod = stdin.readLineSync();
      if (vvod == '0') {
        print('конес игры, ты набрал $ochki очков');
        break;
      }

      int? otvetPolzovatelya = int.tryParse(vvod ?? '');

      if (otvetPolzovatelya == null || otvetPolzovatelya < 1 || otvetPolzovatelya > tekushiyVopros.varianti.length) {
        print('неправильно.');
      } else {
        if (tekushiyVopros.proverka(otvetPolzovatelya - 1)) {
          print('правильно +80 очков');
          ochki++;
        } else {
          print('непрравильно');
        }
      } }
    
    itog();
  }

    void itog() {
    
    var proverkaRezultata = (int bally) {
      if (bally > 1) return 'красава, ты молодец!';
    }  ; 
    print(proverkaRezultata(ochki));
    print('общее количество вопросов было задано: ${Vopros.vsegoVoprosov} вопроса');
  }
}