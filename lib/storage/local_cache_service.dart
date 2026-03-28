import '../models/address_model.dart';
import '../models/product_model.dart';
import '../models/saved_model.dart';

class LocalCacheService {
  final List<SavedModel> _favorites = <SavedModel>[];
  final List<AddressModel> _addresses = <AddressModel>[];
  final List<ProductModel> _recentlyViewedProducts = <ProductModel>[];

  List<SavedModel> get favorites => List<SavedModel>.unmodifiable(_favorites);

  List<AddressModel> get addresses =>
      List<AddressModel>.unmodifiable(_addresses);

  List<ProductModel> get recentlyViewedProducts =>
      List<ProductModel>.unmodifiable(_recentlyViewedProducts);

  void setFavorites(List<SavedModel> favorites) {
    _favorites
      ..clear()
      ..addAll(favorites);
  }

  void toggleFavorite(SavedModel favorite) {
    final int index =
        _favorites.indexWhere((SavedModel item) => item.productId == favorite.productId);

    if (index >= 0) {
      _favorites.removeAt(index);
      return;
    }

    _favorites.add(favorite);
  }

  void setAddresses(List<AddressModel> addresses) {
    _addresses
      ..clear()
      ..addAll(addresses);
  }

  void addAddress(AddressModel address) {
    final int index = _addresses.indexWhere((AddressModel item) => item.id == address.id);

    if (index >= 0) {
      _addresses[index] = address;
      return;
    }

    _addresses.add(address);
  }

  void removeAddress(String addressId) {
    _addresses.removeWhere((AddressModel item) => item.id == addressId);
  }

  void addRecentlyViewedProduct(ProductModel product) {
    _recentlyViewedProducts.removeWhere(
      (ProductModel item) => item.id == product.id,
    );
    _recentlyViewedProducts.insert(0, product);

    if (_recentlyViewedProducts.length > 20) {
      _recentlyViewedProducts.removeLast();
    }
  }

  void clearRecentlyViewedProducts() {
    _recentlyViewedProducts.clear();
  }
}
