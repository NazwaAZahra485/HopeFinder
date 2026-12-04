class gempa_bumi {
  final String tanggal;
  final String jam;
  final DateTime dateTimeUtc;
  final double latitude;
  final double longitude;
  final double magnitude;
  final String kedalaman;
  final String wilayah;
  final String potensi;
  final String dirasakan;
  final String? shakemapFilename;

  // Constructor
  const gempa_bumi({
    required this.tanggal,
    required this.jam,
    required this.dateTimeUtc,
    required this.latitude,
    required this.longitude,
    required this.magnitude,
    required this.kedalaman,
    required this.wilayah,
    required this.potensi,
    required this.dirasakan,
    this.shakemapFilename,
  });

  // Bikin ID
  String get gempaID =>
    '${dateTimeUtc.toIso8601String()}_${latitude.toStringAsFixed(2)}_${longitude.toStringAsFixed(2)}';

  // Cek potensi tsunami
  bool get hasTsunamiPotential =>
    potensi.toLowerCase().contains('berpotensi tsunami') &&
    !potensi.toLowerCase().contains('tidak berpotensi');

  // Cek di Bandung atau ngga
  bool get isBandung =>
    dirasakan.toLowerCase().contains('bandung') ||
    wilayah.toLowerCase().contains('bandung');

  factory gempa_bumi.fromJson(Map<String, dynamic> json) {
    // Parse Koordinat Gempa (latitude,longitude)
    final koordinat = (json['Coordinates'] as String? ?? '0,0').split(',');
    final latitude = double.tryParse(koordinat[0].trim()) ?? 0.0;
    final longitude = koordinat.length > 1
        ? (double.tryParse(koordinat[1].trim()) ?? 0.0)
        : 0.0;

    return gempa_bumi(
      tanggal: json['Tanggal'] as String? ?? '',
      jam: json['Jam'] as String? ?? '',
      dateTimeUtc: DateTime.tryParse(json['DateTime'] as String? ?? '') ??
          DateTime.now().toUtc(),
      latitude: latitude,
      longitude: longitude,
      magnitude: double.tryParse(json['Magnitude']?.toString() ?? '0') ?? 0.0,
      kedalaman: json['Kedalaman'] as String? ?? '',
      wilayah: json['Wilayah'] as String? ?? '',
      potensi: json['Potensi'] as String? ?? '',
      dirasakan: json['Dirasakan'] as String? ?? '-',
      shakemapFilename: json['Shakemap'] as String?,
    );
  }
}