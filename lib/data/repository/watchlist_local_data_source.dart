import 'dart:convert';
import 'package:wishlist_reorder_assignment/data/model/stock_model.dart';


class WatchlistLocalRepository {
  List<StockModel> getDummyStocks() {
    final List data = jsonDecode(_dummyJson);

    return data.map((e) => StockModel.fromJson(e)).toList();
  }
}

const String _dummyJson = '''
[
  {
    "name": "RELIANCE",
    "exchange": "NSE",
    "price": "2850.50",
    "change": "+25.30 (0.89%)",
    "isUp": true
  },
  {
    "name": "TCS",
    "exchange": "NSE",
    "price": "3420.10",
    "change": "-10.20 (0.30%)",
    "isUp": false
  },
  {
    "name": "HDFCBANK",
    "exchange": "NSE",
    "price": "1650.00",
    "change": "+5.00 (0.30%)",
    "isUp": true
  },
  {
    "name": "ASIANPAINTS",
    "exchange": "NSE",
    "price": "2537.40",
    "change": "+6.60 (0.26%)",
    "isUp": true
  },
  {
    "name": "NIFTY IT",
    "exchange": "NSE",
    "price": "35185.00",
    "change": "+874.91 (2.55%)",
    "isUp": true
  },
  {
    "name": "RELIANCE SEP 1880 CE",
    "exchange": "NSE",
    "price": "0.00",
    "change": "0.00 (0.00%)",
    "isUp": true
  }
]
''';