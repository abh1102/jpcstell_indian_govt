import 'package:get/get.dart';

import '../model/city_price.dart';

class PriceController extends GetxController {
  // ----------------------------------------------------------
  // PERIOD SELECTOR
  // ----------------------------------------------------------

  final selectedPeriod = 1.obs;

  final periods = [
    '1W',
    '1M',
    '3M',
    '6M',
    '1Y',
  ];

  // ----------------------------------------------------------
  // PRODUCT / CITY SELECTIONS
  // ----------------------------------------------------------

  final selectedProduct = 'TMT Bars'.obs;

  final productOptions = [
    'TMT Bars',
    'Steel Sheets',
    'Wire Rod',
    'Angles',
  ];

  final selectedCity = 'Mumbai'.obs;

  final cityOptions = [
    'Mumbai',
    'Delhi',
    'Kolkata',
    'Chennai',
  ];

  // ----------------------------------------------------------
  // CHART
  // ----------------------------------------------------------

  final chartData = <double>[
    52000,
    53500,
    55000,
    54500,
    54000,
    55200,
    55200,
    56200,
    55000,
    56500,
    57000,
    56500,
  ];

  // ----------------------------------------------------------
  // OTHER CITIES
  // ----------------------------------------------------------

  final otherCities = <CityPrice>[
    const CityPrice(
      city: 'Delhi',
      price: '₹ 55,900',
      change: '+150',
    ),
    const CityPrice(
      city: 'Kolkata',
      price: '₹ 54,900',
      change: '+250',
    ),
    const CityPrice(
      city: 'Chennai',
      price: '₹ 54,700',
      change: '+180',
    ),
  ];

  // ----------------------------------------------------------
  // SELECTIONS
  // ----------------------------------------------------------

  void selectPeriod(int index) {
    selectedPeriod.value = index;
  }

  void selectProduct(String value) {
    selectedProduct.value = value;
  }

  void selectCity(String value) {
    selectedCity.value = value;
  }
}
