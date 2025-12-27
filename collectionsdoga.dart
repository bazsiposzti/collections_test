import 'dart:io';

void main() {
  // 1. feladat
  // createFile("players.txt");
  // createFile("cars.txt");

  // 2. feladat
  // deleteFile("players.txt");

  // 3. feladat
  // print("\n--- Employees ---");
  // List<String> employees = readFile("employees.txt");
  // printContent(employees);

  // 4. feladat
  List<int> numbersToAdd = [8, 0, 5, 1, 3, 2, 11, 19, 1];
  addNumbers("numbers.txt", numbersToAdd);

  print("\n--- Numbers (növekvő sorrendben) ---");
  List<String> numbersContent = readFile("numbers.txt");
  printNumbers(numbersContent);
}

//1.feladat
// void createFile(String fileName) {
//   try {
//     File file = File(fileName);
//     if (file.existsSync()) {
//       print("$fileName már létezik.");
//     } else {
//       file.createSync();
//       print("$fileName létrehozása sikeres.");
//     }
//   } catch (e) {
//     print("$fileName létrehozása sikertelen.");
//   }
// }

//////////////////////////////////////////////////
// 2. feladat
//////////////////////////////////////////////////
// void deleteFile(String fileName) {
//   try {
//     File file = File(fileName);
//     if (file.existsSync()) {
//       file.deleteSync();
//       print("$fileName törlése sikeres.");
//     } else {
//       print("$fileName nem létezik, nem törölhető.");
//     }
//   } catch (e) {
//     print("$fileName törlése sikertelen.");
//   }
// }


// 3. feladat

List<String> readFile(String fileName) {
  try {
    File file = File(fileName);
    return file.readAsLinesSync();
  } catch (e) {
    print("Hiba a fájl olvasásakor: $fileName");
    return [];
  }
}

// void printContent(List<String> content) {
//   List<String> females = [];
//   List<String> males = [];

//   for (var line in content) {
//     if (line.toLowerCase().contains("female")) {
//       females.add(line);
//     } else if (line.toLowerCase().contains("male")) {
//       males.add(line);
//     }
//   }

//   for (var f in females) {
//     print(f);
//   }
//   for (var m in males) {
//     print(m);
//   }
// }

//////////////////////////////////////////////////
// 4. feladat
//////////////////////////////////////////////////
void addNumbers(String fileName, List<int> numbers) {
  File file = File(fileName);

  if (!file.existsSync()) {
    file.createSync();
  }

  String line = numbers.join(", ");
  file.writeAsStringSync("\n$line", mode: FileMode.append);
}

void printNumbers(List<String> content) {
  List<int> numbers = [];

  for (var line in content) {
    if (line.trim().isEmpty) continue; // üres sor kihagyása

    List<String> parts = line.split(",");

    for (var part in parts) {
      String value = part.trim();

      if (value.isEmpty) continue; // üres rész kihagyása

      int? number = int.tryParse(value);
      if (number != null) {
        numbers.add(number);
      }
    }
  }

  numbers.sort();

  for (var number in numbers) {
    print(number);
  }
}
