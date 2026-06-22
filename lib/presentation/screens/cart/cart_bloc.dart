import 'package:ecommerc_productlist/core/usecases/usecase.dart';
import 'package:ecommerc_productlist/data/models/cart_item.dart';
import 'package:ecommerc_productlist/core/usecases/cart/add_to_cart.dart';
import 'package:ecommerc_productlist/core/usecases/cart/get_cart_items.dart';
import 'package:ecommerc_productlist/core/usecases/cart/update_quantity.dart';
import 'package:ecommerc_productlist/data/models/product.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Events
abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object> get props => [];
}

class LoadCartEvent extends CartEvent {}

class AddProductToCartEvent extends CartEvent {
  final Product product;

  const AddProductToCartEvent({required this.product});

  @override
  List<Object> get props => [product];
}

class UpdateCartQuantityEvent extends CartEvent {
  final Product product;
  final int quantity;

  const UpdateCartQuantityEvent({required this.product, required this.quantity});

  @override
  List<Object> get props => [product, quantity];
}

// States
abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItem> items;
  
  double get totalAmount {
    return items.fold(0, (total, item) => total + (item.product.price * item.quantity));
  }

  const CartLoaded({required this.items});

  @override
  List<Object> get props => [items];
}

class CartError extends CartState {
  final String message;

  const CartError({required this.message});

  @override
  List<Object> get props => [message];
}

// BLoC
class CartBloc extends Bloc<CartEvent, CartState> {
  final GetCartItems getCartItems;
  final AddToCart addToCart;
  final UpdateQuantity updateQuantity;

  CartBloc({
    required this.getCartItems,
    required this.addToCart,
    required this.updateQuantity,
  }) : super(CartInitial()) {
    on<LoadCartEvent>((event, emit) async {
      emit(CartLoading());
      final failureOrItems = await getCartItems(NoParams());
      emit(failureOrItems.fold(
        (failure) => CartError(message: failure.message),
        (items) => CartLoaded(items: items),
      ));
    });

    on<AddProductToCartEvent>((event, emit) async {
      final failureOrSuccess = await addToCart(event.product);
      failureOrSuccess.fold(
        (failure) => emit(CartError(message: failure.message)),
        (_) => add(LoadCartEvent()), // reload cart after adding
      );
    });

    on<UpdateCartQuantityEvent>((event, emit) async {
      final failureOrSuccess = await updateQuantity(UpdateQuantityParams(product: event.product, quantity: event.quantity));
      failureOrSuccess.fold(
        (failure) => emit(CartError(message: failure.message)),
        (_) => add(LoadCartEvent()), // reload cart
      );
    });
  }
}
