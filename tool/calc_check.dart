import '../lib/utils/pirolysis_calculator.dart';

void main() {
  for (final kg in [1.0, 10.0]) {
    print('=== ${kg.toInt()} kg ===');
    for (final spec in kPlasticSpecs) {
      final e = calculatePyrolysisEstimate(kg, spec.id);
      print('${spec.shortName}: bbm=${e['bbm_liter']} residu=${e['residu_kg']} '
          'gas=${e['gas_kg']} yield=${e['yield_persen']} '
          'dens=${e['densitas_kg_l']} emisi=${e['emisi_hemat_kg']} '
          'rp=${e['nilai_ekonomi_idr']}');
    }
  }
  print('--- resolusi label ---');
  for (final raw in [
    'PET (Botol Minum)',
    'HDPE (Botol Susu, Galon)',
    'LDPE (Kantong Plastik)',
    'PP (Tutup Botol)',
    'PS (Styrofoam)',
    'Campuran',
    'Mixed Waste',
    'mix',
    '6',
    null
  ]) {
    final s = resolvePlasticType(raw);
    print('$raw -> ${s.id}/${s.shortName}');
  }
}
