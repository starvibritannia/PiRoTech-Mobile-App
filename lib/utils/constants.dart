// lib/utils/constants.dart
//
// Nilai di file ini disinkronkan dengan pirolysis_calculator.dart dan web.
// Untuk perhitungan BBM/residu/emisi, gunakan fungsi di pirolysis_calculator.dart
// agar tidak terjadi duplikasi rumus.

class AppConstants {
  // Thresholds (Batas Aman)
  static const double tempSafeMin = 20.0;
  static const double tempSafeMax = 450.0;
  static const double pressSafeMax = 300.0;

  // Kontrol Otomatis (Heater & Fan)
  static const double heaterAutoOff = 420.0;
  static const double heaterAutoOn = 380.0;
  static const double fanAutoOn = 400.0;

  // Konstanta Perhitungan Ekonomi & Lingkungan
  static const double fuelPricePerLiter = 6800.0;
  static const double combustionEmissionFactor =
      3.5; // kg CO2-eq per kg plastik
  static const double landfillEmissionFactor = 0.253; // kg CO2 per kg plastik
  static const double openBurningEmissionMin = 0.673; // kg CO2 per kg plastik
  static const double openBurningEmissionMax = 4.605; // kg CO2 per kg plastik

  // Data Jenis Plastik (kode, nama, yield, densitas, residu)
  static const List<Map<String, dynamic>> plasticTypes = [
    {
      'id': '1',
      'name': 'PET (Botol Minum)',
      'minYield': 0.107,
      'maxYield': 0.107,
      'densityKgPerL': 1.00,
      'residueRate': 0.035,
    },
    {
      'id': '2',
      'name': 'HDPE (Botol Susu, Galon)',
      'minYield': 0.822,
      'maxYield': 0.822,
      'densityKgPerL': 0.78,
      'residueRate': 0.065,
    },
    {
      'id': '4',
      'name': 'LDPE (Kantong Plastik)',
      'minYield': 0.580,
      'maxYield': 0.580,
      'densityKgPerL': 0.70,
      'residueRate': 0.043,
    },
    {
      'id': '5',
      'name': 'PP (Tutup Botol, Kemasan Makanan)',
      'minYield': 0.618,
      'maxYield': 0.618,
      'densityKgPerL': 0.75,
      'residueRate': 0.010,
    },
    {
      'id': '6',
      'name': 'PS (Styrofoam)',
      'minYield': 0.500,
      'maxYield': 0.500,
      'densityKgPerL': 0.91,
      'residueRate': 0.001,
    },
    {
      'id': 'mix',
      'name': 'Campuran',
      'minYield': 0.368,
      'maxYield': 0.4994,
      'densityKgPerL': 0.80,
      'residueRate': 0.031,
    },
  ];
}
