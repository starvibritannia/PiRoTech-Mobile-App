// lib/utils/pirolysis_calculator.dart
//
// Sumber kebenaran tunggal (single source of truth) untuk perhitungan
// yield, densitas, residu, dan emisi PiRoTech.
//
// Disinkronkan dengan web PiRoTech dan rujukan jurnal:
// - Javed dkk. (2023), Polymers 15(1), 24.
// - Setiyo dkk. (2025), Mechanical Engineering for Society and Industry 5(1).
// - Shareefdeen & ElGazar (2024), Applied Sciences 14(14), 6156.
// - Siahaan dkk. (2025), TEKNIK 46(3), 279-286.

class PlasticSpec {
  final String id;
  final String shortName;
  final String fullName;
  final double minYield;
  final double maxYield;
  final double densityKgPerL;
  final double residueRate;
  final double calorificMJPerKg;

  const PlasticSpec({
    required this.id,
    required this.shortName,
    required this.fullName,
    required this.minYield,
    required this.maxYield,
    required this.densityKgPerL,
    required this.residueRate,
    required this.calorificMJPerKg,
  });

  double get avgYield => (minYield + maxYield) / 2.0;
  double get yieldPercent => avgYield * 100.0;
}

const String kCalculationVersion = 'javed-2023_setiyo-2025_shareefdeen-2024';
const double kFuelPricePerLiter = 6800.0;
const double kEmissionReductionFactor = 3.5; // kg CO2-eq / kg plastik
const double kLandfillEmissionFactor = 0.253; // kg CO2 / kg plastik
const double kOpenBurningEmissionMin = 0.673;
const double kOpenBurningEmissionMax = 4.605;
const double kFuelDensityMin = 0.78;
const double kFuelDensityMax = 0.82;

const List<PlasticSpec> kPlasticSpecs = [
  PlasticSpec(
    id: '1',
    shortName: 'PET',
    fullName: 'PET (Botol Minum)',
    minYield: 0.107,
    maxYield: 0.107,
    densityKgPerL: 1.00,
    residueRate: 0.035,
    calorificMJPerKg: 42.4,
  ),
  PlasticSpec(
    id: '2',
    shortName: 'HDPE',
    fullName: 'HDPE (Botol Susu, Galon)',
    minYield: 0.822,
    maxYield: 0.822,
    densityKgPerL: 0.78,
    residueRate: 0.065,
    calorificMJPerKg: 45.9,
  ),
  PlasticSpec(
    id: '4',
    shortName: 'LDPE',
    fullName: 'LDPE (Kantong Plastik)',
    minYield: 0.580,
    maxYield: 0.580,
    densityKgPerL: 0.70,
    residueRate: 0.043,
    calorificMJPerKg: 46.2,
  ),
  PlasticSpec(
    id: '5',
    shortName: 'PP',
    fullName: 'PP (Tutup Botol, Kemasan Makanan)',
    minYield: 0.618,
    maxYield: 0.618,
    densityKgPerL: 0.75,
    residueRate: 0.010,
    calorificMJPerKg: 46.2,
  ),
  PlasticSpec(
    id: '6',
    shortName: 'PS',
    fullName: 'PS (Styrofoam)',
    minYield: 0.500,
    maxYield: 0.500,
    densityKgPerL: 0.91,
    residueRate: 0.001,
    calorificMJPerKg: 42.8,
  ),
  PlasticSpec(
    id: 'mix',
    shortName: 'MIX',
    fullName: 'Campuran',
    minYield: 0.368,
    maxYield: 0.4994,
    densityKgPerL: 0.80,
    residueRate: 0.031,
    calorificMJPerKg: 44.7,
  ),
];

double roundTo(double value, int decimals) {
  return double.parse(value.toStringAsFixed(decimals));
}

/// Resolusi jenis plastik dari ID, kode, maupun label.
/// HDPE dan LDPE dicocokkan lebih dulu agar tidak tertukar dengan
/// string pendek seperti PET, PP, atau PS.
PlasticSpec resolvePlasticType(String? raw) {
  final token = (raw ?? 'mix').trim().toUpperCase();

  if (token.contains('HDPE')) return kPlasticSpecs[1];
  if (token.contains('LDPE')) return kPlasticSpecs[2];

  for (final spec in kPlasticSpecs) {
    if (spec.id.toUpperCase() == token || spec.shortName == token) {
      return spec;
    }
  }

  if (token.startsWith('PET')) return kPlasticSpecs[0];
  if (token == 'PP' || token.startsWith('PP ')) return kPlasticSpecs[3];
  if (token == 'PS' || token.startsWith('PS ')) return kPlasticSpecs[4];
  return kPlasticSpecs.last; // MIX
}

String plasticTypeCode(String? raw) => resolvePlasticType(raw).id;

String plasticTypeName(String? raw) => resolvePlasticType(raw).shortName;

/// Perhitungan lengkap sesuai rumus web dan jurnal.
/// Durasi dan suhu TIDAK dipakai dalam estimasi BBM.
Map<String, dynamic> calculatePyrolysisEstimate(
    double weightKg, String? plasticType) {
  final spec = resolvePlasticType(plasticType);
  final avgYield = spec.avgYield;
  final yieldPercent = roundTo(avgYield * 100.0, 1);

  if (weightKg.isNaN || weightKg <= 0) {
    return {
      'bbm_liter': 0.0,
      'residu_kg': 0.0,
      'gas_kg': 0.0,
      'yield_persen': yieldPercent,
      'densitas_kg_l': spec.densityKgPerL,
      'jenis_plastik': spec.shortName,
      'emisi_hemat_kg': 0.0,
      'nilai_ekonomi_idr': 0,
      'calc_source': kCalculationVersion,
    };
  }

  // Jangan bulatkan fuelWeightKg sebelum dibagi densitas agar tidak
  // terjadi galat pembulatan ganda.
  final fuelWeightKg = weightKg * avgYield;
  final bbmLiter = roundTo(fuelWeightKg / spec.densityKgPerL, 2);
  final residuRawKg = weightKg * spec.residueRate;
  final residuKg = roundTo(residuRawKg, 2);
  final gasKg = roundTo(
      (weightKg - fuelWeightKg - residuRawKg).clamp(0.0, double.infinity), 2);
  final emisiHematKg = roundTo(weightKg * kEmissionReductionFactor, 2);
  final nilaiEkonomiIdr = (bbmLiter * kFuelPricePerLiter).round();

  return {
    'bbm_liter': bbmLiter,
    'residu_kg': residuKg,
    'gas_kg': gasKg,
    'yield_persen': yieldPercent,
    'densitas_kg_l': spec.densityKgPerL,
    'jenis_plastik': spec.shortName,
    'emisi_hemat_kg': emisiHematKg,
    'nilai_ekonomi_idr': nilaiEkonomiIdr,
    'calc_source': kCalculationVersion,
  };
}
