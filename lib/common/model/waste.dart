class Waste {
  final String name;
  final String assetPath;

  const Waste({required this.name, required this.assetPath});
}

const List<Waste> wasteTypes = [
  Waste(name: 'مخلفات الشعير', assetPath: 'assets/shaeer.jpg'),
  Waste(name: 'مخلفات الذرة', assetPath: 'assets/thra.jpg'),
  Waste(name: 'مخلفات الفول', assetPath: 'assets/foul.jpg'),
  Waste(name: 'مخلفات الكركديه', assetPath: 'assets/karkadeh.jpg'),
  Waste(name: 'مخلفات القمح', assetPath: 'assets/kmeh.jpg'),
  Waste(name: 'مخلفات العدس', assetPath: 'assets/Barley.jpg'),
];
