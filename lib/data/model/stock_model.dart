class StockModel {
  String? name;
  String? exchange;
  String? price;
  String? change;
  bool? isUp;

  StockModel({this.name, this.exchange, this.price, this.change, this.isUp});

  StockModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    exchange = json['exchange'];
    price = json['price'];
    change = json['change'];
    isUp = json['isUp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['exchange'] = this.exchange;
    data['price'] = this.price;
    data['change'] = this.change;
    data['isUp'] = this.isUp;
    return data;
  }
}
