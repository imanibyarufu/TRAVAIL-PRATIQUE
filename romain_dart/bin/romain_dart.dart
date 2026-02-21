 import 'dart:io';

// ===============================
// Fonction 1 : Arabe → Romain
// ===============================
String arabeRomain(int nombre) {
  if (nombre <= 0 || nombre > 3999) {
    return "Erreur : nombre doit être entre 1 et 3999";
  }

  final Map<int, String> conversion = {
    1000: 'M',
    900: 'CM',
    500: 'D',
    400: 'CD',
    100: 'C',
    90: 'XC',
    50: 'L',
    40: 'XL',
    10: 'X',
    9: 'IX',
    5: 'V',
    4: 'IV',
    1: 'I',
  };

  String resultat = "";

  conversion.forEach((valeur, symbole) {
    while (nombre >= valeur) {
      resultat += symbole;
      nombre -= valeur;
    }
  });

  return resultat;
}

// ===============================
// Fonction 2 : Romain → Arabe
// ===============================
int romainArabe(String romain) {
  final Map<String, int> conversion = {
    'I': 1,
    'V': 5,
    'X': 10,
    'L': 50,
    'C': 100,
    'D': 500,
    'M': 1000,
  };

  int total = 0;

  for (int i = 0; i < romain.length; i++) {
    int valeurActuelle = conversion[romain[i]] ?? 0;

    if (i + 1 < romain.length) {
      int valeurSuivante = conversion[romain[i + 1]] ?? 0;

      if (valeurActuelle < valeurSuivante) {
        total -= valeurActuelle;
      } else {
        total += valeurActuelle;
      }
    } else {
      total += valeurActuelle;
    }
  }

  return total;
}

// ===============================
// Fonction principale (Test)
// ===============================
void main() {
  print("=== TEST CONVERSION ===");

  // Test 1 : Arabe → Romain
  int nombre = 2024;
  String romain = arabeRomain(nombre);
  print("$nombre en romain = $romain");

  // Test 2 : Romain → Arabe
  String chiffreRomain = "XIV";
  int arabe = romainArabe(chiffreRomain);
  print("$chiffreRomain en arabe = $arabe");

  // Test interactif utilisateur
  print("\nEntrez un nombre arabe : ");
  int? entree = int.tryParse(stdin.readLineSync()!);

  if (entree != null) {
    print("Conversion en romain : ${arabeRomain(entree)}");
  }

  print("\nEntrez un nombre romain : ");
  String? romainInput = stdin.readLineSync();

  if (romainInput != null) {
    print("Conversion en arabe : ${romainArabe(romainInput.toUpperCase())}");
  }
}
