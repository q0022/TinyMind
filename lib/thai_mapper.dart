import 'language_mapper.dart';

class ThaiMapper implements LanguageMapper {
  @override
  String get languageCode => 'th';

  @override
  String get languageName => 'Thai';

  // ตารางแมปปิ้ง English -> Thai (Kedmanee Layout)
  static const Map<String, String> _enToThMap = {
    'q': 'ๆ', 'w': 'ไ', 'e': 'ำ', 'r': 'พ', 't': 'ะ', 'y': 'ั', 'u': 'ี', 'i': 'ร', 'o': 'น', 'p': 'ย', '[': 'บ', ']': 'ล', '\\': 'ฃ',
    'a': 'ฟ', 's': 'ห', 'd': 'ก', 'f': 'ด', 'g': 'เ', 'h': '้', 'j': '่', 'k': 'า', 'l': 'ส', ';': 'ว', "'": 'ง',
    'z': 'ผ', 'x': 'ป', 'c': 'แ', 'v': 'อ', 'b': 'ิ', 'n': 'ื', 'm': 'ท', ',': 'ม', '.': 'ใ', '/': 'ฝ',
    'Q': '๐', 'W': '"', 'E': 'ฎ', 'R': 'ฑ', 'T': 'ธ', 'Y': 'ํ', 'U': '๊', 'I': 'ณ', 'O': 'ฯ', 'P': 'ญ', '{': 'ฐ', '}': '', '|': 'ฅ',
    'A': 'ฤ', 'S': 'ฆ', 'D': 'ฏ', 'F': 'โ', 'G': 'ฌ', 'H': '็', 'J': '๋', 'K': 'ษ', 'L': 'ศ', ':': 'ซ', '"': '.',
    'Z': '(', 'X': ')', 'C': 'ฉ', 'V': 'ฮ', 'B': 'ฺ', 'N': '์', 'M': '?', '<': 'ฒ', '>': 'ฬ', '?': 'ฦ',
    '1': 'ๅ', '2': '/', '3': '_', '4': 'ภ', '5': 'ถ', '6': 'ุ', '7': 'ึ', '8': 'ค', '9': 'ต', '0': 'จ', '-': 'ข', '=': 'ช',
    '!': '+', '@': '๑', '#': '๒', '\$': '๓', '%': '๔', '^': 'ู', '&': '฿', '*': '๕', '(': '๖', ')': '๗', '_': '๘', '+': '๙',
  };

  static final Map<String, String> _thToEnMap = _enToThMap.map((k, v) => MapEntry(v, k));

  // รายชื่อคำภาษาไทยยอดนิยม
  static const Set<String> _commonThWords = {
    'สวัสดี', 'ครับ', 'ค่ะ', 'และ', 'หรือ', 'แต่', 'เป็น', 'มี', 'ได้', 'ให้', 'การ', 'ความ', 'ที่', 'ใน', 'ของ', 'เพื่อ', 'จะ', 'มา', 'ไป',
    'ทำ', 'เรียน', 'ทำงาน', 'ด้วย', 'จาก', 'นี้', 'นั้น', 'บอก', 'พูด', 'ถาม', 'คิด', 'ดู', 'เห็น', 'อยาก', 'ชอบ', 'รัก', 'คน', 'บ้าน',
    'เมือง', 'วัน', 'เวลา', 'ปี', 'เดือน', 'งาน', 'เงิน', 'น้ำ', 'ไฟ', 'ใจ', 'ตัว', 'อย่าง', 'เช่น', 'เรา', 'เขา', 'เธอ', 'มัน', 'ใคร',
    'อะไร', 'ไหน', 'เมื่อไหร่', 'อย่างไร', 'ทำไม', 'เนื่องจาก', 'เพราะ', 'ดังนั้น', 'จึง', 'ก็', 'ยัง', 'แล้ว', 'อีก', 'กว่า', 'มาก',
    'น้อย', 'ดี', 'ชั่ว', 'สูง', 'ต่ำ', 'ใหญ่', 'เล็ก', 'ใหม่', 'เก่า', 'เร็ว', 'ช้า', 'ก่อน', 'หลัง', 'แรก', 'สุดท้าย', 'จริง', 'เท็จ',
    'ใช่', 'ไม่ใช่', 'เข้าใจ', 'ไม่เข้าใจ', 'ขอบคุณ', 'ขอโทษ', 'ยินดี', 'ตกลง', 'ยกเลิก', 'บันทึก', 'เปิด', 'ปิด', 'สร้าง', 'ลบ',
    'เพิ่ม', 'ลด', 'ค้นหา', 'กรุณา', 'โปรด', 'ช่วย', 'หน่อย', 'นะ', 'คะ', 'ด้วยนะ', 'เขียน', 'โค้ด', 'โปรแกรม', 'คอมพิวเตอร์',
    'ดีใจ', 'ดึก', 'ตรวจสอบ', 'ทดสอบ', 'อ.พาน', 'จ้า', 'อิอิ', '555', '5555', '55555',
    'แบบ', 'ว่า', 'แบบว่า', 'แปล', 'แปลว่า', 'เพราะว่า', 'แต่ว่า', 'คิดว่า', 'บอกว่า', 'เรียกว่า', 'ถือว่า',
    'ใช่ป่ะ', 'ใช่มั้ย', 'แล้วใช่ป่ะ', 'แล้วใช่มั้ย', 'ป่ะ', 'มั้ย', 'อ่ะ', 'เนี่ย', 'แหละ', 'เลย', 'กำลัง', 'ต้อง', 'ต้องการ',
    'สามารถ', 'ปัญหา', 'ระบบ', 'ข้อมูล', 'ไฟล์', 'หน้าจอ', 'คีย์บอร์ด', 'ภาษา', 'ภาษาไทย', 'อังกฤษ', 'เปลี่ยน', 'สลับ',
    'ถูกต้อง', 'ผิด', 'แก้', 'แก้ไข', 'คำผิด', 'เหมือน', 'เหมือนกัน', 'ยังไง', 'นิดนึง', 'เดี๋ยว', 'ตอนนี้', 'พรุ่งนี้', 'เมื่อวาน', 'วันนี้',
    'เฉย', 'เฉยๆ', 'เลยๆ', 'เรื่อย', 'เรื่อยๆ', 'ค่อย', 'ค่อยๆ', 'บ่อย', 'บ่อยๆ', 'ง่าย', 'ง่ายๆ', 'สบาย', 'สบายๆ',
    'ละ', 'ล่ะ', 'ซะ', 'สิ', 'เถอะ', 'หรอก', 'มั้ง', 'เนอะ', 'จัง', 'แบบละ', 'แบบล่ะ', 'เอาละ', 'ดีละ', 'ไปละ', 'สังเกต', 'อนุญาต',
  };

  // ตารางปุ่มข้างเคียงในแนวนอนบนคีย์บอร์ด QWERTY สำหรับตรวจจับนิ้วเบียดขณะพิมพ์ลืมเปลี่ยนภาษา
  static const Map<String, List<String>> _qwertyAdjacentKeys = {
    'q': ['w'], 'w': ['q', 'e'], 'e': ['w', 'r'], 'r': ['e', 't'], 't': ['r', 'y'],
    'y': ['t', 'u'], 'u': ['y', 'i'], 'i': ['u', 'o'], 'o': ['i', 'p'], 'p': ['o', '['],
    '[': ['p', ']'], ']': ['[', '\\'], '\\': [']'],
    'a': ['s'], 's': ['a', 'd'], 'd': ['s', 'f'], 'f': ['d', 'g'], 'g': ['f', 'h'],
    'h': ['g', 'j'], 'j': ['h', 'k'], 'k': ['j', 'l'], 'l': ['k', ';'], ';': ['l', "'"],
    "'": [';'],
    'z': ['x'], 'x': ['z', 'c'], 'c': ['x', 'v'], 'v': ['c', 'b'], 'b': ['v', 'n'],
    'n': ['b', 'm'], 'm': ['n', ','], ',': ['m', '.'], '.': [',', '/'], '/': ['.'],
  };

  @override
  String convertToTarget(String input) {
    final sb = StringBuffer();
    for (int i = 0; i < input.length; i++) {
      final char = input[i];
      sb.write(_enToThMap[char] ?? char);
    }
    return sb.toString();
  }

  @override
  String convertFromTarget(String input) {
    final sb = StringBuffer();
    for (int i = 0; i < input.length; i++) {
      final char = input[i];
      sb.write(_thToEnMap[char] ?? char);
    }
    return sb.toString();
  }

  @override
  bool isValidPattern(String text) {
    if (text.isEmpty) return false;
    if (RegExp(r'([ก-ฮ])\1\1').hasMatch(text)) return false; // ห้ามมีพยัญชนะตัวเดียวกันซ้ำ 3 ตัวติดกัน (เช่น ลลล)
    if (RegExp(r'[ิีึืั็ํุู][ิีึืั็ํุู]').hasMatch(text)) return false;
    if (RegExp(r'[่้๊๋์][่้๊๋์]').hasMatch(text)) return false;
    if (RegExp(r'[ิีึืั็ํุู][ะาำ]|[ะาำ][ิีึืั็ํุู]').hasMatch(text)) return false; // สระบน/ล่างและสระท้ายคำห้ามติดกัน
    if (RegExp(r'[่้๊๋์][ิีึืั็ํุู]').hasMatch(text)) return false; // วรรณยุกต์มาก่อนสระไม่ได้
    if (RegExp(r'[่้๊๋][ก-ฮ]ะ').hasMatch(text)) return false; // วรรณยุกต์ห้ามอยู่ก่อนพยัญชนะที่ตามด้วยสระอะ
    if (RegExp(r'ะ[่้๊๋]').hasMatch(text)) return false; // สระอะห้ามตามด้วยวรรณยุกต์
    
    // ไม้ยมก (ๆ) ห้ามอยู่ตำแหน่งแรก และห้ามอยู่กึ่งกลางคำเดี่ยว
    if (text.startsWith('ๆ')) return false;
    if (text.contains('ๆ') && !text.endsWith('ๆ')) return false;

    final firstChar = text[0];
    if (RegExp(r'[ิีึืั็ํุู่้๊๋์]').hasMatch(firstChar)) return false;

    // ตัวลากข้าง (ๅ) ต้องตามหลัง ฤ หรือ ฦ เท่านั้น
    if (text.contains('ๅ')) {
      for (int i = 0; i < text.length; i++) {
        if (text[i] == 'ๅ') {
          if (i == 0 || !(text[i - 1] == 'ฤ' || text[i - 1] == 'ฦ')) {
            return false;
          }
        }
      }
    }

    for (var thWord in _commonThWords) {
      if (text.contains(thWord) && text.length - thWord.length <= 2) {
        return true;
      }
    }

    return RegExp(r'[ก-ฮ]+[ะ-์]*').hasMatch(text);
  }

  @override
  bool isValidPatternStrict(String thText, String originalEnText) {
    if (thText.isEmpty || thText.length < 3) return false;

    // ห้ามมีพยัญชนะไทยตัวเดียวกันซ้ำ 3 ตัวติดกัน (เช่น ลลล ใน แลลละ)
    if (RegExp(r'([ก-ฮ])\1\1').hasMatch(thText)) return false;

    // หากข้อความมีความยาวมาก (เช่น เกิน 9 ตัวอักษร) เราจะมองว่าเป็น "ประโยคยาว"
    // และผ่อนปรนกฎการตรวจสอบโครงสร้างคำเดี่ยวบางข้อที่อาจทำให้เกิด false positive
    final isSentence = thText.length > 9;

    // ไม้ยมก (ๆ) ห้ามอยู่ตำแหน่งแรกสุดของข้อความ
    if (thText.startsWith('ๆ')) return false;

    // ต้องมีเฉพาะตัวอักษรไทย วรรณยุกต์ ตัวเลข และจุด (โดยจุดต้องไม่อยู่ตำแหน่งแรก)
    if (!RegExp(r'^[ก-์\d.]+$').hasMatch(thText)) return false;
    if (thText.startsWith('.')) return false;

    // ตรวจสอบโครงสร้างคำที่มีจุดทศนิยมหรืออักษรย่อ (.)
    if (thText.contains('.')) {
      final parts = thText.split('.');
      for (int i = 0; i < parts.length - 1; i++) {
        final part = parts[i];
        if (i == 0) {
          final isValidAbbrPrefix = RegExp(r'^[ก-ฮ]+$').hasMatch(part) ||
              RegExp(r'^เ[ก-ฮ]+$').hasMatch(part) ||
              RegExp(r'^[๐-๙\d]+$').hasMatch(part);
          if (!isValidAbbrPrefix) return false;
        } else {
          final isValidAbbrPart = RegExp(r'^[ก-ฮ]+$').hasMatch(part) ||
              RegExp(r'^[๐-๙\d]+$').hasMatch(part);
          if (!isValidAbbrPart) return false;
        }
      }
    }

    // ตัวแรกต้องเป็นพยัญชนะต้น หรือสระหน้าเท่านั้น
    final firstChar = thText[0];
    if (!RegExp(r'^[ก-ฮเแโใไ]').hasMatch(firstChar)) return false;

    // ห้ามลงท้ายด้วยสระบน/ล่างบางตัว หรือตัวการันต์/พินทุเดี่ยวๆ
    if (RegExp(r'[ั็ฺ]$').hasMatch(thText)) return false;

    // ห้ามสระบน/ล่าง หรือวรรณยุกต์ ซ้อนกันเอง
    if (RegExp(r'[ิีึืั็ํุู][ิีึืั็ํุู]').hasMatch(thText)) return false;
    if (RegExp(r'[่้๊๋์][่้๊๋์]').hasMatch(thText)) return false;
    if (RegExp(r'[่้๊๋์][ิีึืั็ํุู]').hasMatch(thText)) return false; // วรรณยุกต์มาก่อนสระไม่ได้
    if (!isSentence && RegExp(r'[่้๊๋][ก-ฮ]ะ').hasMatch(thText)) return false; // วรรณยุกต์ห้ามอยู่ก่อนพยัญชนะที่ตามด้วยสระอะ (เฉพาะคำเดี่ยว)
    if (RegExp(r'ะ[่้๊๋]').hasMatch(thText)) return false; // สระอะห้ามตามด้วยวรรณยุกต์

    // สระบน/ล่างและสระท้ายคำห้ามติดกัน
    if (RegExp(r'[ิีึืั็ํุู][ะาำ]|[ะาำ][ิีึืั็ํุู]').hasMatch(thText)) return false;

    // สระท้ายคำซ้อนกันเองไม่ได้ (ยกเว้น "าะ" ซึ่งเป็นสระเอาะปกติ เช่น เพราะ, เฉพาะ)
    if (RegExp(r'ะ[ะาำ]|า[าำ]|ำ[ะาำ]').hasMatch(thText)) return false;

    // สระหน้า (เแโใไ) ต้องมีพยัญชนะตามหลัง (ยกเว้นตัวสุดท้ายของประโยคระหว่างพิมพ์)
    const validMuanWords = {
      'ใหญ่', 'ใหม่', 'ให้', 'ใภ้', 'ใช้', 'ใฝ่', 'ใจ', 'ใส่', 'ใหล', 'ใคร',
      'ใคร่', 'ใบ', 'ใส', 'ใด', 'ใน', 'ใช่', 'ใต้', 'ใกล้', 'ใบ้', 'ใย'
    };
    for (int i = 0; i < thText.length - 1; i++) {
      if (['เ', 'แ', 'โ', 'ใ', 'ไ'].contains(thText[i])) {
        if (!RegExp(r'[ก-ฮ]').hasMatch(thText[i + 1])) {
          return false;
        }
        if (thText[i] == 'ใ') {
          final sub = thText.substring(i);
          if (!validMuanWords.any((w) => sub.startsWith(w) || w.startsWith(sub))) {
            return false;
          }
        }
      }
    }

    if (!isSentence) {
      // ไม้ยมก (ๆ) ห้ามอยู่กึ่งกลางคำเดี่ยว
      if (thText.contains('ๆ') && !thText.endsWith('ๆ')) return false;

      // ตัวลากข้าง (ๅ) ต้องตามหลัง ฤ หรือ ฦ เท่านั้น
      if (thText.contains('ๅ')) {
        for (int i = 0; i < thText.length; i++) {
          if (thText[i] == 'ๅ') {
            if (i == 0 || !(thText[i - 1] == 'ฤ' || thText[i - 1] == 'ฦ')) {
              return false;
            }
          }
        }
      }

      // ตัวการันต์ต้องอยู่หลังพยัญชนะ
      if (thText.endsWith('์')) {
        if (thText.length < 2 || !RegExp(r'[ก-ฮ]').hasMatch(thText[thText.length - 2])) {
          return false;
        }
      }

      // ตรวจสอบลำดับพยัญชนะติดต่อกัน (Consonant sequence)
      final matches = RegExp(r'[ก-ฮๆฯ]{4,}').allMatches(thText);
      for (final match in matches) {
        final seq = match.group(0)!;
        if (seq.length >= 5) {
          // อนุญาตให้มีพยัญชนะซ้อนกันได้สูงสุด 7 ตัว หากมี อ, ร, ว, ย อยู่ด้วย (ซึ่งมักทำหน้าที่เป็นสระหรือตัวควบกล้ำ เช่น ทดสอบการ...)
          final hasVocalic = RegExp(r'[อรวย]');
          if (!hasVocalic.hasMatch(seq) || seq.length >= 8) {
            return false;
          }
        }
        if (seq.length == 4) {
          // พยัญชนะซ้อนกัน 4 ตัว ต้องมี รร (รหัน), ว, อ, ร, ย หรือเป็นคำว่า พรหม
          // และหากมีตัว ร เดี่ยวๆ (ไม่มี รร) ตัว ร นั้นจะต้องอยู่ตำแหน่งที่ 2 (index 1) เสมอ (เช่น พรหม, ทรหด, มรดก)
          final hasDoubleR = seq.contains('รร');
          final hasSingleR = seq.contains('ร') && !hasDoubleR;
          
          if (hasSingleR && seq.indexOf('ร') != 1) {
            return false;
          }
          
          if (!hasDoubleR &&
              !seq.contains('ว') &&
              !seq.contains('อ') &&
              !seq.contains('ร') &&
              !seq.contains('ย') &&
              seq != 'พรหม') {
            return false;
          }
        }
      }
    }

    // ตรวจสอบคู่สะกดท้ายคำที่ผิดธรรมชาติ (ตรวจเฉพาะกรณีคำเดี่ยวเช่นกัน)
    if (!isSentence && thText.length >= 3) {
      final lastTwo = thText.substring(thText.length - 2);
      const invalidEndings = {
        'นส', 'ฟส', 'ทส', 'ปส', 'มส', 'กส', 'พส', 'ดส',
        'อซ', 'นซ', 'ดซ', 'กซ', 'มซ', 'ฟซ', 'ทซ', 'ปซ',
        'อฝ', 'นฝ', 'ดฝ', 'กฝ', 'มฝ', 'ฟฝ', 'ทฝ', 'ปฝ'
      };
      if (invalidEndings.contains(lastTwo)) {
        return false;
      }
    }

    // สระอำ (ำ) ห้ามมีพยัญชนะสะกดตามหลังท้ายคำเดี่ยว
    if (!isSentence && RegExp(r'ำ[ก-ฮ]$').hasMatch(thText)) {
      return false;
    }

    // คำที่ยาวตั้งแต่ 5 ตัวอักษรขึ้นไป ต้องมีสระหรือวรรณยุกต์อย่างน้อย 1 ตัว (ยกเว้นคำที่มีพยัญชนะกึ่งสระ อ, ร, ว, ย)
    if (thText.length >= 5 && 
        !RegExp(r'[เแโใไิีึืั็ํุูะาำ่้๊๋์]').hasMatch(thText) &&
        !RegExp(r'[อรวย]').hasMatch(thText)) {
      return false;
    }

    return true;
  }

  @override
  bool isCommonWord(String text) {
    if (_commonThWords.contains(text)) return true;
    if (text.endsWith('ๆ') && text.length >= 2) {
      final base = text.replaceAll(RegExp(r'ๆ+$'), '');
      if (base.isNotEmpty && _commonThWords.contains(base)) return true;
    }
    return false;
  }

  /// ตรวจสอบว่าข้อความนี้อยู่ในคลังคำหลัก, คลังส่วนตัว (Ignore List), หรือเกิดจากการประกอบคำในคลังต่อกัน 100% หรือไม่
  bool isKnownOrCompoundWord(String text, Set<String> userDict) {
    if (text.isEmpty) return false;
    final lower = text.toLowerCase();
    if (_commonThWords.contains(text) || userDict.contains(lower)) {
      return true;
    }

    final int n = text.length;
    if (n > 30) return false;
    final List<bool> dp = List<bool>.filled(n + 1, false);
    dp[0] = true;

    for (int i = 0; i < n; i++) {
      if (!dp[i]) continue;
      // อนุญาตให้ไม้ยมก (ๆ) ต่อท้ายคำในคลังได้ทันที (เช่น เลยๆ, เฉยๆ, ดีๆ, จริงๆ)
      if (i > 0 && text[i] == 'ๆ') {
        dp[i + 1] = true;
      }
      for (int j = i + 2; j <= n; j++) {
        final sub = text.substring(i, j);
        if (_commonThWords.contains(sub) || userDict.contains(sub.toLowerCase())) {
          dp[j] = true;
        }
      }
    }
    return dp[n];
  }

  /// สร้างรายการคำภาษาไทยที่เป็นไปได้จากการกดปุ่มข้างเคียงคลาดเคลื่อน (คัดเฉพาะคำที่มีความหมายในคลังคำเท่านั้น)
  List<String> getKeyboardNeighborThaiCandidates(String enInput) {
    final Set<String> candidates = {};
    if (enInput.length < 3 || enInput.length > 20) return [];
    final String originalTh = convertToTarget(enInput);

    // 1. กรณีเบิ้ลปุ่มข้างเคียง เช่น c]];jk (กด ]] แทน [[ -> แบบว่า)
    for (int i = 0; i < enInput.length - 1; i++) {
      if (enInput[i] == enInput[i + 1]) {
        final neighbors = _qwertyAdjacentKeys[enInput[i]];
        if (neighbors != null) {
          for (final adj in neighbors) {
            final candEn = enInput.substring(0, i) + adj + adj + enInput.substring(i + 2);
            final candTh = convertToTarget(candEn);
            if (candTh != originalTh &&
                !RegExp(r'[เแโใไ]$').hasMatch(candTh) &&
                isValidPatternStrict(candTh, candEn) &&
                isKnownOrCompoundWord(candTh, const {})) {
              candidates.add(candTh);
            }
          }
        }
      }
    }

    // 2. กรณีกดปุ่มข้างเคียงคลาดเคลื่อน 1 ตำแหน่ง
    for (int i = 0; i < enInput.length; i++) {
      // ล็อกปุ่ม 'q' (ๆ) ท้ายคำไม่ให้ถูกเปลี่ยนเป็น 'w' (ไ)
      if (i == enInput.length - 1 && enInput[i] == 'q') continue;
      final neighbors = _qwertyAdjacentKeys[enInput[i]];
      if (neighbors != null) {
        for (final adj in neighbors) {
          final candEn = enInput.substring(0, i) + adj + enInput.substring(i + 1);
          final candTh = convertToTarget(candEn);
          if (candTh != originalTh &&
              !RegExp(r'[เแโใไ]$').hasMatch(candTh) &&
              isValidPatternStrict(candTh, candEn) &&
              isKnownOrCompoundWord(candTh, const {})) {
            candidates.add(candTh);
          }
        }
      }
    }

    return candidates.toList();
  }

  /// สร้างรายการคำภาษาอังกฤษที่เป็นไปได้จากการกดปุ่มข้างเคียงคลาดเคลื่อน (Adjacent Key Candidates)
  List<String> getKeyboardNeighborEnglishCandidates(String enInput) {
    final Set<String> candidates = {};
    if (enInput.length < 4 || enInput.length > 20) return [];
    final String lower = enInput.toLowerCase();

    // 1. กรณีเบิ้ลปุ่มข้างเคียง เช่น hekko (กด kk แทน ll -> hello)
    for (int i = 0; i < lower.length - 1; i++) {
      if (lower[i] == lower[i + 1]) {
        final neighbors = _qwertyAdjacentKeys[lower[i]];
        if (neighbors != null) {
          for (final adj in neighbors) {
            if (!RegExp(r'^[a-z]$').hasMatch(adj)) continue;
            final cand = lower.substring(0, i) + adj + adj + lower.substring(i + 2);
            if (RegExp(r'^[a-z]+$').hasMatch(cand)) {
              candidates.add(_matchCasing(enInput, cand));
            }
          }
        }
      }
    }

    // 2. กรณีกดปุ่มข้างเคียงคลาดเคลื่อน 1 ตำแหน่ง เช่น hellp -> hello, tesr -> test, hel;o -> hello
    for (int i = 0; i < lower.length; i++) {
      final neighbors = _qwertyAdjacentKeys[lower[i]];
      if (neighbors != null) {
        for (final adj in neighbors) {
          if (!RegExp(r'^[a-z]$').hasMatch(adj)) continue;
          final cand = lower.substring(0, i) + adj + lower.substring(i + 1);
          if (RegExp(r'^[a-z]+$').hasMatch(cand)) {
            candidates.add(_matchCasing(enInput, cand));
          }
        }
      }
    }

    return candidates.toList();
  }

  String _matchCasing(String original, String lowerCandidate) {
    if (original.isEmpty || lowerCandidate.isEmpty) return lowerCandidate;
    if (original == original.toUpperCase() && original != original.toLowerCase()) {
      return lowerCandidate.toUpperCase();
    }
    if (original[0] == original[0].toUpperCase() && original[0] != original[0].toLowerCase()) {
      return lowerCandidate[0].toUpperCase() + lowerCandidate.substring(1);
    }
    return lowerCandidate;
  }

  /// แก้คำผิดจากการกดปุ่มข้างเคียงหลังสลับภาษา (ทำงานเฉพาะกับคำที่ไม่อยู่ในคลัง Dict / Ignore List เท่านั้น)
  String? tryFixKeyboardTypoFromDict(String thText, String enInput, Set<String> userDict) {
    if (thText.isEmpty || enInput.isEmpty) return null;

    // หากคำนี้อยู่ในคลัง Dict หรือ Ignore List อยู่แล้ว ไม่ต้องแก้ไขใดๆ ทั้งสิ้น
    if (isKnownOrCompoundWord(thText, userDict)) {
      return null;
    }

    // 1. ตรวจสอบกรณีเบิ้ลปุ่มข้างเคียงผิด (เช่น c]];jk -> แลลว่า -> แก้เป็น c[[;jk -> แบบว่า)
    // เทียบเป้าหมายกับคลังคำมาตรฐาน (const {}) เท่านั้น เพื่อป้องกันไม่ให้ดึงคำพิมพ์ผิดที่เคยค้างใน Ignore List มาทับ
    for (int i = 0; i < enInput.length - 1; i++) {
      if (enInput[i] == enInput[i + 1]) {
        final neighbors = _qwertyAdjacentKeys[enInput[i]];
        if (neighbors != null) {
          for (final adj in neighbors) {
            final candEn = enInput.substring(0, i) + adj + adj + enInput.substring(i + 2);
            final candTh = convertToTarget(candEn);
            if (isValidPatternStrict(candTh, candEn) && isKnownOrCompoundWord(candTh, const {})) {
              return candTh;
            }
          }
        }
      }
    }

    // 2. ตรวจสอบกรณีกดปุ่มข้างเคียงผิด 1 ตำแหน่ง เมื่อคำเดิมมีพยัญชนะซ้ำผิดธรรมชาติหรือโครงสร้างผิดปกติ
    final bool hasSuspiciousDoubleConsonant =
        RegExp(r'([ก-ฮ])\1').hasMatch(thText) && !thText.contains('รร');
    if (hasSuspiciousDoubleConsonant || !isValidPatternStrict(thText, enInput)) {
      for (int i = 0; i < enInput.length; i++) {
        final neighbors = _qwertyAdjacentKeys[enInput[i]];
        if (neighbors != null) {
          for (final adj in neighbors) {
            final candEn = enInput.substring(0, i) + adj + enInput.substring(i + 1);
            final candTh = convertToTarget(candEn);
            if (isValidPatternStrict(candTh, candEn) && isKnownOrCompoundWord(candTh, const {})) {
              return candTh;
            }
          }
        }
      }
    }

    return null;
  }
}
