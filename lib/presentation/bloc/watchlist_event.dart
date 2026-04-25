import 'package:wishlist_reorder_assignment/data/model/stock_model.dart';

abstract class WatchlistEvent {}

class LoadWatchlist extends WatchlistEvent {
  int watchlistId;
  LoadWatchlist({required this.watchlistId});
}

class UpdateWatchlist extends WatchlistEvent {
  List<StockModel> updatedStocks;

  UpdateWatchlist({required this.updatedStocks});
}

class ReorderWatchlist extends WatchlistEvent {
  final int oldIndex;
  final int newIndex;

  ReorderWatchlist({required this.oldIndex, required this.newIndex});
}
