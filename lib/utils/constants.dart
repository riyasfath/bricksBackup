import 'package:bricksnmix/utils/config.dart';

class ApiConstants {
  static String SERVER_URL = ApiConfig.baseUrl;

  static String userSignInEndpoint = '$SERVER_URL/accounts/api/v2/login/';
  static String userTempRegisterEndpoint =
      '$SERVER_URL/accounts/api/temporary-user-register/';
  static String customerSignupEndpoint =
      '$SERVER_URL/accounts/customer-signup/';
  static String sellerSignupEndpoint = '$SERVER_URL/accounts/seller-signup/';
  static String userProfileEndpoint = '$SERVER_URL/accounts/v2/profile-update/';
  static String logoutEndpoint = '$SERVER_URL/accounts/api/v2/logout/';
  static String userSimpleProfileEndpoint =
      '$SERVER_URL/accounts/api/simple-profile/';

  static String getSingleProductEndpoint =
      '$SERVER_URL/accounts/getAllProducts/';
  static String trendingProductsEndpoint =
      '$SERVER_URL/accounts/trending-products/';
  static String fastMovingProductsEndpoint =
      '$SERVER_URL/accounts/fast-moving-products/';
  static String offerProductsEndpoint =
      '$SERVER_URL/accounts/getOfferProducts/';
  static String bannersEndpoint = '$SERVER_URL/accounts/banners/';
  static String categoryBannerEndpoint = '$SERVER_URL/accounts/category-banners/';
  static String trendingBrandsEndpoint =
      '$SERVER_URL/accounts/getTrendingBrands/';
  static String getMinimumQuantityEndpoint =
      '$SERVER_URL/accounts/api/product-minimum-quantity/';

  static String getProductsEndpoint = '$SERVER_URL/accounts/product/';
  static String deleteProductByIdEndpoint(int productId) =>
      '$SERVER_URL/accounts/product/$productId/';
  static String addProductEndpoint = '$SERVER_URL/accounts/product/';

  static String getCategoriesEndpoint = '$SERVER_URL/accounts/categories/';
  static String getSubcategoriesEndpoint(int categoryId) =>
      '$SERVER_URL/accounts/categories/$categoryId/';

  // Product and Stock-related Endpoints
  static String updateProductStockEndpoint(int productId) =>
      '$SERVER_URL/accounts/product/$productId/';

  // Seller Logout Endpoint
  static String sellerLogoutEndpoint = '$SERVER_URL/accounts/api/v2/logout/';

  // Cart
  static String getCartEndpoint = '$SERVER_URL/accounts/cart/';
  static String addToCartEndpoint = '$SERVER_URL/accounts/cart/';
  static String deleteFromCartEndpoint = '$SERVER_URL/accounts/cart/';
  static String updateCartQuantityEndpoint =
      '$SERVER_URL/accounts/update_cart/';

  // Address
  static String addAddressEndpoint = '$SERVER_URL/accounts/addresses/';
  static String deleteAddressByIdEndpoint(int addressId) =>
      '$SERVER_URL/accounts/addresses/$addressId/';
  static String getAddressByIdEndpoint(int addressId) =>
      '$SERVER_URL/accounts/addresses/$addressId/';
  static String updateAddressEndpoint(int addressId) =>
      '$SERVER_URL/accounts/addresses/$addressId/';
  static String selectDeliveryAddressEndpoint =
      '$SERVER_URL/accounts/select_delivery_option/';

  static String orderSummaryEndpoint = '$SERVER_URL/accounts/order-checkout/';
  static String placeOrderEndpoint = '$SERVER_URL/accounts/place_order/';

  // Category
  static String getCategoriesbottomEndpoint =
      '$SERVER_URL/accounts/categories/';
  static String getProductByCategoryEndpoint(int categoryId) =>
      '$SERVER_URL/accounts/customer-categories/$categoryId/';

  // Orders
  static String getAllOrdersEndpoint = '$SERVER_URL/accounts/all-orders/';
  static String getPendingOrdersEndpoint =
      '$SERVER_URL/accounts/pending-orders/';
  static String getDeliveredOrdersEndpoint =
      '$SERVER_URL/accounts/delivered-orders/';
  static String getOrderByIdEndpoint(int orderId) =>
      '$SERVER_URL/accounts/all-orders/$orderId';

  // Services
  static String searchProductsEndpoint = '$SERVER_URL/accounts/search-product/';
  static String getProductByBrandIdEndpoint(int brandId) =>
      '$SERVER_URL/accounts/customer-brand/$brandId/';
  static String searchCategoriesEndpoint =
      '$SERVER_URL/accounts/search-product/';
  static String searchShoppingCategoriesEndpoint =
      '$SERVER_URL/accounts/search-product/';

  // Wishlist
  static String addToWishlistEndpoint = '$SERVER_URL/accounts/api/wishlist/';
  static String deleteProductFromWishlistEndpoint(int productId) =>
      '$SERVER_URL/accounts/api/wishlist/$productId/';
  static String addToWishlistFromCartEndpoint =
      '$SERVER_URL/accounts/api/cart-wishlist/';

  // HomePage Contact Details
  static String homePageContactDetailsEndpoint =
      '$SERVER_URL/accounts/api/superadmin-contacts/';

  // Get Session id
  static String getSessionIdEndPoint =
      '$SERVER_URL/accounts/api/create-sessionid/';

  // Rating
  static String addReviewsEndPoint = '$SERVER_URL/accounts/api/reviews/add/';
  static String getReviewsEndPoint(int productId) =>
      '$SERVER_URL/accounts/api/reviews/$productId/';
}
