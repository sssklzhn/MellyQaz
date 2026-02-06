class AudioAssets {
  // Казахские звуки
  static const String kazakhA = 'assets/sounds/kazakh/a.mp3';
  static const String kazakhB = 'assets/sounds/kazakh/b.mp3';
  static const String kazakhV = 'assets/sounds/kazakh/v.mp3';
  static const String kazakhG = 'assets/sounds/kazakh/g.mp3';
  static const String kazakhD = 'assets/sounds/kazakh/d.mp3';
  static const String kazakhE = 'assets/sounds/kazakh/e.mp3';
  static const String kazakhYo = 'assets/sounds/kazakh/yo.mp3';
  static const String kazakhZh = 'assets/sounds/kazakh/zh.mp3';
  static const String kazakhZ = 'assets/sounds/kazakh/z.mp3';
  static const String kazakhI = 'assets/sounds/kazakh/i.mp3';
  static const String kazakhY = 'assets/sounds/kazakh/y.mp3';
  static const String kazakhK = 'assets/sounds/kazakh/k.mp3';
  static const String kazakhL = 'assets/sounds/kazakh/l.mp3';
  static const String kazakhM = 'assets/sounds/kazakh/m.mp3';
  static const String kazakhN = 'assets/sounds/kazakh/n.mp3';
  static const String kazakhO = 'assets/sounds/kazakh/o.mp3';
  static const String kazakhP = 'assets/sounds/kazakh/p.mp3';
  static const String kazakhR = 'assets/sounds/kazakh/r.mp3';
  static const String kazakhS = 'assets/sounds/kazakh/s.mp3';
  static const String kazakhT = 'assets/sounds/kazakh/t.mp3';
  static const String kazakhU = 'assets/sounds/kazakh/u.mp3';
  static const String kazakhYu = 'assets/sounds/kazakh/yu.mp3';
  static const String kazakhF = 'assets/sounds/kazakh/f.mp3';
  static const String kazakhKh = 'assets/sounds/kazakh/kh.mp3';
  static const String kazakhTs = 'assets/sounds/kazakh/ts.mp3';
  static const String kazakhCh = 'assets/sounds/kazakh/ch.mp3';
  static const String kazakhSh = 'assets/sounds/kazakh/sh.mp3';
  static const String kazakhSch = 'assets/sounds/kazakh/sch.mp3';
  static const String kazakhHardSign = 'assets/sounds/kazakh/hard_sign.mp3';
  static const String kazakhYy = 'assets/sounds/kazakh/y.mp3';
  static const String kazakhIWithoutDot = 'assets/sounds/kazakh/i_without_dot.mp3';
  static const String kazakhSoftSign = 'assets/sounds/kazakh/soft_sign.mp3';
  static const String kazakhEHard = 'assets/sounds/kazakh/e_hard.mp3';
  static const String kazakhYa = 'assets/sounds/kazakh/ya.mp3';
  
  // Казахские специфические буквы
  static const String kazakhAE = 'assets/sounds/kazakh/ae.mp3';
  static const String kazakhOE = 'assets/sounds/kazakh/oe.mp3';
  static const String kazakhUU = 'assets/sounds/kazakh/uu.mp3';
  static const String kazakhGH = 'assets/sounds/kazakh/gh.mp3';
  static const String kazakhQ = 'assets/sounds/kazakh/q.mp3';
  static const String kazakhNG = 'assets/sounds/kazakh/ng.mp3';
  static const String kazakhH = 'assets/sounds/kazakh/h.mp3';
  
  // Русские звуки
  static const String russianA = 'assets/sounds/russian/a.mp3';
  static const String russianB = 'assets/sounds/russian/b.mp3';
  static const String russianV = 'assets/sounds/russian/v.mp3';
  static const String russianG = 'assets/sounds/russian/g.mp3';
  static const String russianD = 'assets/sounds/russian/d.mp3';
  static const String russianE = 'assets/sounds/russian/e.mp3';
  static const String russianYo = 'assets/sounds/russian/yo.mp3';
  static const String russianZh = 'assets/sounds/russian/zh.mp3';
  static const String russianZ = 'assets/sounds/russian/z.mp3';
  static const String russianI = 'assets/sounds/russian/i.mp3';
  static const String russianY = 'assets/sounds/russian/y.mp3';
  static const String russianK = 'assets/sounds/russian/k.mp3';
  static const String russianL = 'assets/sounds/russian/l.mp3';
  static const String russianM = 'assets/sounds/russian/m.mp3';
  static const String russianN = 'assets/sounds/russian/n.mp3';
  static const String russianO = 'assets/sounds/russian/o.mp3';
  static const String russianP = 'assets/sounds/russian/p.mp3';
  static const String russianR = 'assets/sounds/russian/r.mp3';
  static const String russianS = 'assets/sounds/russian/s.mp3';
  static const String russianT = 'assets/sounds/russian/t.mp3';
  static const String russianU = 'assets/sounds/russian/u.mp3';
  static const String russianF = 'assets/sounds/russian/f.mp3';
  static const String russianKh = 'assets/sounds/russian/kh.mp3';
  static const String russianTs = 'assets/sounds/russian/ts.mp3';
  static const String russianCh = 'assets/sounds/russian/ch.mp3';
  static const String russianSh = 'assets/sounds/russian/sh.mp3';
  static const String russianSch = 'assets/sounds/russian/sch.mp3';
  static const String russianHardSign = 'assets/sounds/russian/hard_sign.mp3';
  static const String russianYy = 'assets/sounds/russian/y.mp3';
  static const String russianSoftSign = 'assets/sounds/russian/soft_sign.mp3';
  static const String russianEHard = 'assets/sounds/russian/e.mp3';
  static const String russianYu = 'assets/sounds/russian/yu.mp3';
  static const String russianYa = 'assets/sounds/russian/ya.mp3';
  
  // Получить звук для казахской буквы
  static String getKazakhSound(String letter) {
    switch (letter) {
      case 'Ә': return kazakhAE;
      case 'Ө': return kazakhOE;
      case 'Ү': return kazakhUU;
      case 'Ғ': return kazakhGH;
      case 'Қ': return kazakhQ;
      case 'Ң': return kazakhNG;
      case 'Ұ': return kazakhUU;
      case 'Һ': return kazakhH;
      case 'А': return kazakhA;
      case 'Б': return kazakhB;
      case 'В': return kazakhV;
      case 'Г': return kazakhG;
      case 'Д': return kazakhD;
      case 'Е': return kazakhE;
      case 'Ё': return kazakhYo;
      case 'Ж': return kazakhZh;
      case 'З': return kazakhZ;
      case 'И': return kazakhI;
      case 'Й': return kazakhY;
      case 'К': return kazakhK;
      case 'Л': return kazakhL;
      case 'М': return kazakhM;
      case 'Н': return kazakhN;
      case 'О': return kazakhO;
      case 'П': return kazakhP;
      case 'Р': return kazakhR;
      case 'С': return kazakhS;
      case 'Т': return kazakhT;
      case 'У': return kazakhU;
      case 'Ф': return kazakhF;
      case 'Х': return kazakhKh;
      case 'Ц': return kazakhTs;
      case 'Ч': return kazakhCh;
      case 'Ш': return kazakhSh;
      case 'Щ': return kazakhSch;
      case 'Ъ': return kazakhHardSign;
      case 'Ы': return kazakhYy;
      case 'І': return kazakhIWithoutDot;
      case 'Ь': return kazakhSoftSign;
      case 'Э': return kazakhEHard;
      case 'Ю': return kazakhYu;
      case 'Я': return kazakhYa;
      default: return kazakhA;
    }
  }
  
  // Получить звук для русской буквы
  static String getRussianSound(String letter) {
    switch (letter) {
      case 'А': return russianA;
      case 'Б': return russianB;
      case 'В': return russianV;
      case 'Г': return russianG;
      case 'Д': return russianD;
      case 'Е': return russianE;
      case 'Ё': return russianYo;
      case 'Ж': return russianZh;
      case 'З': return russianZ;
      case 'И': return russianI;
      case 'Й': return russianY;
      case 'К': return russianK;
      case 'Л': return russianL;
      case 'М': return russianM;
      case 'Н': return russianN;
      case 'О': return russianO;
      case 'П': return russianP;
      case 'Р': return russianR;
      case 'С': return russianS;
      case 'Т': return russianT;
      case 'У': return russianU;
      case 'Ф': return russianF;
      case 'Х': return russianKh;
      case 'Ц': return russianTs;
      case 'Ч': return russianCh;
      case 'Ш': return russianSh;
      case 'Щ': return russianSch;
      case 'Ъ': return russianHardSign;
      case 'Ы': return russianYy;
      case 'Ь': return russianSoftSign;
      case 'Э': return russianEHard;
      case 'Ю': return russianYu;
      case 'Я': return russianYa;
      default: return russianA;
    }
  }
}