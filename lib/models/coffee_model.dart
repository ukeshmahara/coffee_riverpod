/// Model — pure data, no logic, no Flutter imports
class CoffeeItemModel{
  final String id;
  final String name;
  final int priceNPR;

  const CoffeeItemModel({
    required this.id,
    required this.name,
    required this.priceNPR,
  });
}