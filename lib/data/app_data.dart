import '../models/monastery_model.dart';

class AppData {
  static final List<Monastery> monasteries = [
    const Monastery(
      id: '1',
      name: 'Rumtek Monastery',
      location: 'Near Gangtok, Sikkim',
      imageAsset: 'assets/images/monastery1.png',
    ),
    const Monastery(
      id: '2',
      name: 'Pemayangtse Monastery',
      location: 'Near Pelling, Sikkim',
      imageAsset: 'assets/images/monastery2.png',
    ),
    const Monastery(
      id: '3',
      name: 'Tashiding Monastery',
      location: 'Near Yuksom, Sikkim',
      imageAsset: 'assets/images/monastery3.png',
    ),
    const Monastery(
      id: '4',
      name: 'Enchey Monastery',
      location: 'Gangtok, Sikkim',
      imageAsset: 'assets/images/monastery_hero.png',
    ),
    const Monastery(
      id: '5',
      name: 'Ralang Monastery',
      location: 'Near Ravangla, Sikkim',
      imageAsset: 'assets/images/monastery1.png',
    ),
  ];
}
