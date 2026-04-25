
import 'package:bloc/bloc.dart';
import 'package:wishlist_reorder_assignment/data/repository/watchlist_local_data_source.dart';
import 'package:wishlist_reorder_assignment/data/model/stock_model.dart';
import 'package:wishlist_reorder_assignment/presentation/bloc/watchlist_event.dart';
import 'package:wishlist_reorder_assignment/presentation/bloc/watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  final WatchlistLocalRepository dataSource;
  WatchlistBloc({required this.dataSource}) : super(WatchlistInitial()) {
    on<LoadWatchlist>(_onLoad);
    on<UpdateWatchlist>(_onUpdate);
    on<ReorderWatchlist>(_onReorder);
  }

  List<StockModel> _stocks = [];

  void _onLoad(LoadWatchlist event, Emitter emit) {
    _stocks = dataSource.getDummyStocks();
    emit(WatchlistLoaded(stocks: List.from(_stocks)));
  }

  void _onUpdate(UpdateWatchlist event, Emitter emit) {
    _stocks = event.updatedStocks;
    emit(WatchlistLoaded(stocks: List.from(_stocks)));
  }

  void _onReorder(ReorderWatchlist event, Emitter emit) {
    int oldIndex = event.oldIndex;
    int newIndex = event.newIndex;

    if (newIndex > oldIndex) newIndex--;

    final item = _stocks.removeAt(oldIndex);
    _stocks.insert(newIndex, item);

    emit(WatchlistLoaded(stocks: List.from(_stocks)));
  }
}
