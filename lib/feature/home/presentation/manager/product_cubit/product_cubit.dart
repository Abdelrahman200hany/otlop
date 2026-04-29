import 'package:bloc/bloc.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/domain/repo/home_repo.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this.homeRepo) : super(ProductInitial());

  final HomeRepo homeRepo;
  List<ProductEntitiy> productslist = [];

  Future<void> getAllProdcuts() async {
    emit(ProductLoading());
    var result = await homeRepo.getAllProduct();
    result.fold((failure) => emit(ProductFaulire(failure.errormessage)), (
      prodcuts,
    ) {
      productslist = prodcuts;

      emit((ProductSuccess(prodcuts)));
    });
  }

  void searchProducts(String query) {
    if (query.isEmpty) {
      emit(ProductSuccess(productslist));
      return;
    }

    final filteredProducts = productslist.where((product) {
      return product.foodTitle!.toLowerCase().contains(query.toLowerCase());
    }).toList();

    emit(ProductSuccess(filteredProducts));
  }

  void sortPriceLowToHigh() {
    final sortedList = List<ProductEntitiy>.from(productslist)
      ..sort((a, b) => (a.foodprice ?? 0).compareTo(b.foodprice ?? 0));

    emit(ProductSuccess(sortedList));
  }

  void sortPriceHighToLow() {
    final sortedList = List<ProductEntitiy>.from(productslist)
      ..sort((a, b) => (b.foodprice ?? 0).compareTo(a.foodprice ?? 0));

    emit(ProductSuccess(sortedList));
  }

  void sortByRating() {
    final sortedList = List<ProductEntitiy>.from(productslist)
      ..sort((a, b) => (b.foodRating ?? 0).compareTo(a.foodRating ?? 0));

    emit(ProductSuccess(sortedList));
  }
}
