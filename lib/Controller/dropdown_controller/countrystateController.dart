import 'package:bricksnmix/domain/countriesModel.dart';
import 'package:bricksnmix/domain/stateModel.dart';
import 'package:bricksnmix/services/countries_state_services.dart';
import 'package:get/get.dart';

class CountryStateController extends GetxController {
  RxList<CountriesModel> countryList = <CountriesModel>[].obs;
  RxBool isLoading = false.obs;
  RxString selectedCountry = "".obs;
  RxList<StatesModel> stateList = <StatesModel>[].obs;
  RxBool isLoadingStates = false.obs;
  RxString selectedState = "".obs;

  @override
  void onInit() {
    super.onInit();
    fetchCountries();
  }

  // Fetch Countries from API
  Future<void> fetchCountries() async {
    isLoading(true);
    try {
      List<CountriesModel> countries = await CountryService.getCountries();
      if (countries.isNotEmpty) {
        countryList.assignAll(countries);

      } else {
        print("No countries found.");
      }
    } catch (e) {
      print("Error fetching countries: $e");
    } finally {
      isLoading(false);
    }
  }

  // Fetch States when a country is selected
  Future<void> fetchStates(String country) async {
    isLoadingStates(true);
    try {
      List<StatesModel> states = await CountryService.getStates(country);
      if (states.isNotEmpty) {
        stateList.assignAll(states);
      } else {
        stateList.clear();
      }
    } catch (e) {
      print("Error fetching states: $e");
    } finally {
      isLoadingStates(false);
    }
  }

  // Handle country selection
  void selectCountry(String country) {
    selectedCountry.value = country;
    fetchStates(country); // Fetch states when country changes
  }

  // Handle state selection
  void selectState(String state) {
    selectedState.value = state;
  }
}
