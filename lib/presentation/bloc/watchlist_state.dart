import 'package:wishlist_reorder_assignment/data/model/stock_model.dart';

abstract class WatchlistState {}

class WatchlistInitial extends WatchlistState {}

class WatchlistLoaded extends WatchlistState {
  final List<StockModel> stocks;

  WatchlistLoaded({required this.stocks});
}
