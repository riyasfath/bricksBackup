import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/domain/bannerModel.dart';
import 'package:bricksnmix/domain/bannerProductModel.dart';
import 'package:bricksnmix/domain/brandModel.dart';
import 'package:bricksnmix/domain/brandProductModel.dart';
import 'package:bricksnmix/domain/connect_option_model.dart';
import 'package:bricksnmix/domain/minimumQuantityModel.dart';
import 'package:bricksnmix/domain/nearestsupplierModel.dart';
import 'package:bricksnmix/domain/notificationModel.dart';
import 'package:bricksnmix/domain/productModel.dart';
import 'package:bricksnmix/domain/offerProductModel.dart';
import 'package:bricksnmix/domain/sponsorModel.dart';
import 'package:bricksnmix/domain/sponsorProductModel.dart';
import 'package:bricksnmix/domain/supplierBrandModel.dart';
import 'package:bricksnmix/domain/trendingBrandModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:dio/dio.dart' as dio;
import 'package:dio/dio.dart';

class HomeServices {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<List<ProductModel>> getTrendingProducts(
    AccessController accessController,
  ) async {
    final dioInstance = Dio();
    final dio.Response response;

    if (accessController.checkingIsLoggedIn.value) {
      final token = await getToken();

      if (token == null) {
        print("No token found for this user");
        return [];
      }

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      response = await dioInstance.get(
        ApiConstants.trendingProductsEndpoint,
        options: options,
      );
    } else {
      final sessionId = await getStoredSessionId();

      if (sessionId == null) {
        print("No session id found for this user");
        return [];
      }

      final options = Options(
        headers: {
          'Cookie': 'sessionid=$sessionId',
        },
      );

      response = await dioInstance.get(
        ApiConstants.trendingProductsEndpoint,
        options: options,
      );
    }
    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<ProductModel> productsList = (jsonResponse["Data"] as List)
            .map((json) => ProductModel.fromJson(json))
            .toList();

        return productsList;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  //Brand
  static Future<List<BrandModel>> getbrands() async {
    final dio = Dio();
    final response = await dio.get(ApiConstants.brandEndpoint);

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<BrandModel> brandData = (jsonResponse["Data"] as List)
            .map((json) => BrandModel.fromJson(json))
            .toList();
        return brandData;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load Sponsor list');
    }
  }

  static Future<List<BrandProductModel>> getBrandProduct(int sellerId) async {
    final dio = Dio();
    final response = await dio.get(ApiConstants.brandProductEndpoint(sellerId));

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1" && jsonResponse["Data"] is List) {
        final dataList = jsonResponse["Data"] as List;
        return dataList
            .map((json) => BrandProductModel.fromJson(json))
            .toList();
      } else {
        return [];
      }
    } else {
      throw Exception('Failed to load products: ${response.statusCode}');
    }
  }

//Top Rated
  static Future<List<ProductModel>> getTopRatedProducts(
    AccessController accessController,
  ) async {
    final dioInstance = Dio();
    final dio.Response response;

    if (accessController.checkingIsLoggedIn.value) {
      final token = await getToken();

      if (token == null) {
        print("No token found for this user");
        return [];
      }

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      response = await dioInstance.get(
        ApiConstants.topRatedProductsEndpoint,
        options: options,
      );
    } else {
      final sessionId = await getStoredSessionId();

      if (sessionId == null) {
        print("No session id found for this user");
        return [];
      }

      final options = Options(
        headers: {
          'Cookie': 'sessionid=$sessionId',
        },
      );

      response = await dioInstance.get(
        ApiConstants.topRatedProductsEndpoint,
        options: options,
      );
    }
    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<ProductModel> productsList = (jsonResponse["Data"] as List)
            .map((json) => ProductModel.fromJson(json))
            .toList();

        return productsList;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<List<ProductModel>> getSingleProduct(
    int productId,
    AccessController accessController,
  ) async {
    final dioInstance = dio.Dio();
    final dio.Response response;

    final token = await getToken();

    if (token == null) {
      final sessionId = await getStoredSessionId();
      if (sessionId == null) {
        print("No session id found for this user");
        return [];
      }

      final options = Options(
        headers: {
          'Cookie': 'sessionid=$sessionId',
        },
      );

      response = await dioInstance.get(
        ApiConstants.getSingleProductEndpoint(productId),
        options: options,
      );
    } else {
      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      response = await dioInstance.get(
        ApiConstants.getSingleProductEndpoint(productId),
        options: options,
      );
    }

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        print(
            "response data of single product isPurchased ==> ${jsonResponse["Data"][0]["purchased"]}");
        List<ProductModel> productsList = (jsonResponse["Data"] as List)
            .map((json) => ProductModel.fromJson(json))
            .toList();

        return productsList;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<List<ProductModel>> getFastMovingProducts() async {
    final dioInstance = dio.Dio();
    final dio.Response response;

    final token = await getToken();

    if (token == null) {
      final sessionId = await getStoredSessionId();

      if (sessionId == null) {
        print("No session id found for this user");
        return [];
      }

      final options = Options(
        headers: {
          'Cookie': 'sessionid=$sessionId',
        },
      );

      response = await dioInstance.get(
        ApiConstants.fastMovingProductsEndpoint,
        options: options,
      );
    } else {
      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      response = await dioInstance.get(
        ApiConstants.fastMovingProductsEndpoint,
        options: options,
      );
    }

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<ProductModel> fastMovingProductList =
            (jsonResponse["Data"] as List)
                .map((json) => ProductModel.fromJson(json))
                .toList();

        return fastMovingProductList;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<List<OfferProductModel>> getOfferProducts() async {
    final dioInstance = dio.Dio();
    final dio.Response response;
    final token = await getToken();

    if (token == null) {
      final sessionId = await getStoredSessionId();

      if (sessionId == null) {
        print("No session id found for this user");
        return [];
      }

      final options = Options(
        headers: {
          'Cookie': 'sessionid=$sessionId',
        },
      );

      response = await dioInstance.get(
        ApiConstants.offerProductsEndpoint,
        options: options,
      );
    } else {
      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      response = await dioInstance.get(
        ApiConstants.offerProductsEndpoint,
        options: options,
      );
    }

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<OfferProductModel> specialOfferProducts =
            (jsonResponse["Data"] as List)
                .map((json) => OfferProductModel.fromJson(json))
                .toList();

        return specialOfferProducts;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<List<BannerModel>> getBanner() async {
    final dio = Dio();
    final response = await dio.get(ApiConstants.bannersEndpoint);

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<BannerModel> bannerData = (jsonResponse["Data"] as List)
            .map((json) => BannerModel.fromJson(json))
            .toList();

        return bannerData;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<List<BannerModel>> getAllCategoryBanners() async {
    final dio = Dio();
    final response = await dio.get(ApiConstants.categoryBannerEndpoint);

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<BannerModel> categorybannerData = (jsonResponse["Data"] as List)
            .map((json) => BannerModel.fromJson(json))
            .toList();

        return categorybannerData;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load catetory banners');
    }
  }

  static Future<List<TrendingBrandModel>> getBrands() async {
    final dio = Dio();
    final response = await dio.get(ApiConstants.trendingBrandsEndpoint);

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<TrendingBrandModel> brandData = (jsonResponse["Data"] as List)
            .map((json) => TrendingBrandModel.fromJson(json))
            .toList();

        return brandData;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<List<ProductModel>> getProductByBrandId(int brandId) async {
    final dio = Dio();
    final response =
        await dio.get(ApiConstants.getProductByBrandIdEndpoint(brandId));

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<ProductModel> brandProducts = (jsonResponse["Data"] as List)
            .map((json) => ProductModel.fromJson(json))
            .toList();

        return brandProducts;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<List<ContactModel>> getContactDetails() async {
    final dio = Dio();

    final response = await dio.get(
      ApiConstants.homePageContactDetailsEndpoint,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> contactJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        List<ContactModel> contactList =
            contactJson.map((json) => ContactModel.fromJson(json)).toList();

        return contactList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load contact items');
    }
  }

  static Future<List<MinimumQuantityModel>> getMinimumQuantityDetails(
    int productId,
  ) async {
    final dio = Dio();

    final response = await dio.get(
      ApiConstants.getMinimumQuantityEndpoint(productId),
    );

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<MinimumQuantityModel> quantityList = (jsonResponse["data"] as List)
            .map((json) => MinimumQuantityModel.fromJson(json))
            .toList();

        return quantityList;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to fetch Minimum Quantity');
    }
  }

  static Future<List<ProductModel>> getSimilarProduct(
    int productId,
    AccessController accessController,
  ) async {
    final dioInstance = dio.Dio();
    final dio.Response response;

    final token = await getToken();

    if (token == null) {
      final sessionId = await getStoredSessionId();

      if (sessionId == null) {
        print("No session id found for this user");
        return [];
      }

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      response = await dioInstance.get(
        '${ApiConstants.getSimilarProductEndpoint}$productId',
        options: options,
      );
    } else {
      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      response = await dioInstance.get(
        '${ApiConstants.getSimilarProductEndpoint}$productId',
        options: options,
      );
    }

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "Ok") {
        List<ProductModel> productsList = (jsonResponse["data"] as List)
            .map((json) => ProductModel.fromJson(json))
            .toList();

        return productsList;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load similar products');
    }
  }

  static Future<List<NotificationModel>> getAllNotifcations() async {
    try {
      final dio = Dio();
      final token = await getToken();

      if (token == null) {
        print('No token found');
        return [];
      }

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );
      final response = await dio.get(
        ApiConstants.notificationEndpoint,
        options: options,
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = response.data;

        List<dynamic> notificationJson = jsonData["Data"];

        if (jsonData["Status"] == "1") {
          List<NotificationModel> notificationList = notificationJson
              .map((json) => NotificationModel.fromJson(json))
              .toList();

          return notificationList;
        } else {
          throw Exception('Error: ${jsonData["message"]}');
        }
      } else {
        throw Exception('Failed to load Notifications');
      }
    } on DioException {
      throw Exception('Failed to load Notifications');
    } catch (e) {
      throw Exception(e);
    }
  }

  // mark read
  static Future<bool> markNotificationAsRead(int notificationId) async {
    try {
      final dio = Dio();
      final token = await getToken();

      if (token == null) {
        print('No token found');
        return false;
      }

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      final response = await dio.get(
        ApiConstants.readUnreadnotifiEndpoint(notificationId),
        options: options,
      );

      if (response.statusCode == 200 && response.data['Status'] == "1") {
        return true;
      } else {
        throw Exception('Failed to mark notification as read');
      }
    } catch (e) {
      print('Error: $e');
      return false;
    }
  }

  static Future<List<BannerProductModel>> getBannerProduct(int bannerId) async {
    final dio = Dio();
    final response =
        await dio.get(ApiConstants.bannerProductEndpoint(bannerId));

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<BannerProductModel> bannerProductData =
            (jsonResponse["Data"] as List)
                .map((json) => BannerProductModel.fromJson(json))
                .toList();

        return bannerProductData;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<List<SponsorModel>> getSponsors() async {
    final dio = Dio();
    final response = await dio.get(ApiConstants.sponsorsEndpoint);

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<SponsorModel> sponsorData = (jsonResponse["Data"] as List)
            .map((json) => SponsorModel.fromJson(json))
            .toList();

        return sponsorData;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load Sponsor list');
    }
  }

  static Future<List<SponsorProductModel>> getSponsorProduct(
    int sponsorId,
  ) async {
    final dio = Dio();
    final response =
        await dio.get(ApiConstants.sponsorProductEndpoint(sponsorId));

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<SponsorProductModel> sponsorProductData =
            (jsonResponse["Data"] as List)
                .map((json) => SponsorProductModel.fromJson(json))
                .toList();

        return sponsorProductData;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<List<NearestModel>> getNearestSuppliers({
    required double latitude,
    required double longitude,
    required int radius,
  }) async {
    final dio = Dio();
    final response = await dio.get(ApiConstants.nearestSuppliersEndpoint(
      latitude: latitude,
      longitude: longitude,
      radius: radius,
    ));

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<NearestModel> nearestSuppliers = (jsonResponse["Data"] as List)
            .map((json) => NearestModel.fromJson(json))
            .toList();

        return nearestSuppliers;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load nearest suppliers');
    }
  }

  static Future<List<SupplierBrandModel>> getSupplierbrands(
      int supplierId) async {
    final dio = Dio();
    final response =
        await dio.get(ApiConstants.supplierBrandEndpoint(supplierId));

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<SupplierBrandModel> brandData = (jsonResponse["Data"] as List)
            .map((json) => SupplierBrandModel.fromJson(json))
            .toList();

        return brandData;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load Sponsor list');
    }
  }

  static Future<List<SponsorModel>> getSponsorsById(int supplierId) async {
    try {
      final dio = Dio();
      final response =
          await dio.get(ApiConstants.sponsorsBySupplierIdEndpoint(supplierId));

      if (response.statusCode == 200) {
        final jsonResponse = response.data;

        if (jsonResponse["Status"] == "1") {
          List<SponsorModel> sponsorData = (jsonResponse["Data"] as List)
              .map((json) => SponsorModel.fromJson(json))
              .toList();

          return sponsorData;
        } else {
          throw Exception('Error: ${jsonResponse["message"]}');
        }
      } else {
        throw Exception('Failed to load Sponsor list');
      }
    } catch (e) {
      print(e);
      throw Exception('An error occurred while fetching sponsors: $e');
    }
  }

  static Future<List<ProductModel>> getAllSupplierProduct(
    int supplierId,
  ) async {
    final dio = Dio();
    final response = await dio
        .get(ApiConstants.getAllProductBySupplierIdEndpoint(supplierId));

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<ProductModel> productData = (jsonResponse["data"] as List)
            .map((json) => ProductModel.fromJson(json))
            .toList();

        return productData;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load Sponsor list');
    }
  }

  static Future<List<OfferProductModel>> getOfferProductBySupplierId(
    int supplierId,
  ) async {
    final dio = Dio();
    final response = await dio
        .get(ApiConstants.getOfferProductBySupplierIdEndpoint(supplierId));

    if (response.statusCode == 200) {
      final jsonResponse = response.data;

      if (jsonResponse["Status"] == "1") {
        List<OfferProductModel> productData = (jsonResponse["Data"] as List)
            .map((json) => OfferProductModel.fromJson(json))
            .toList();

        return productData;
      } else {
        throw Exception('Error: ${jsonResponse["message"]}');
      }
    } else {
      throw Exception('Failed to load Sponsor list');
    }
  }
}
